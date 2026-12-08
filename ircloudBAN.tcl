
# ==========================================================
# IRCCloud Guard
# Eggdrop / UnrealIRCd 6.2.7.1
#
# Monitors:
#   SHUN
#   GLINE
#   KLINE
#   GZLINE
#   Channel BAN (+b)
#
# Automatically removes broad IRCCloud hostname restrictions.
# Reports actions to #ops.
# ==========================================================

set icguard_ops "#ops"

# ----------------------------------------------------------
# IRC color codes
# ----------------------------------------------------------

set icguard_reset "\003"
set icguard_red "\00304"
set icguard_blue "\00312"
set icguard_yellow "\00308"
set icguard_green "\00303"
set icguard_grey "\00314"
set icguard_bold "\002"

# ----------------------------------------------------------
# Logging
# ----------------------------------------------------------

proc icguard_log {message} {
    putlog "ICGUARD: $message"
}

# ----------------------------------------------------------
# Report to operations channel
# ----------------------------------------------------------

proc icguard_report {message} {
    global icguard_ops

    puthelp "PRIVMSG $icguard_ops :$message"
    putlog "ICGUARD: $message"
}

# ----------------------------------------------------------
# Validate IRCCloud masks
# ----------------------------------------------------------

proc icguard_valid_mask {type mask} {

    switch -- [string tolower $type] {

        gline -
        shun -
        kline -
        gzline {
            return [regexp -nocase -- {^\*@([a-z0-9.-]+\.irccloud\.com)$} $mask]
        }

        ban {
            return [regexp -nocase -- {^\*!\*@([a-z0-9.-]+\.irccloud\.com)$} $mask]
        }
    }

    return 0
}

# ----------------------------------------------------------
# Remove server restriction
# ----------------------------------------------------------

proc icguard_remove {type mask} {

    global icguard_red icguard_reset

    set command [string toupper $type]

    icguard_log "REMOVING $command: $mask"

    putserv "$command -$mask"

    icguard_report \
        "${icguard_red}${command}${icguard_reset} REMOVAL REQUESTED | Mask: ${icguard_red}$mask${icguard_reset} | Reason: IRCCloud shared-host protection"
}

# ----------------------------------------------------------
# UnrealIRCd TKL_ADD monitoring
# ----------------------------------------------------------

bind raw - NOTICE icguard_raw_notice

proc icguard_raw_notice {from keyword text} {

    global icguard_red icguard_blue
    global icguard_yellow icguard_grey
    global icguard_reset icguard_bold

    if {![string match -nocase "*tkl.TKL_ADD*" $text]} {
        return
    }

    icguard_log "TKL_ADD RECEIVED: $text"

    if {![regexp -nocase -- {tkl\.TKL_ADD.*?(Shun|G-Line|K-Line|GZ-Line) added: '([^']+)'} $text -> type mask]} {

        icguard_log "TKL_ADD PARSER DID NOT MATCH"
        return
    }

    # Extract actual operator.
    set setter "Unknown"
    regexp -- {\[by: ([^\]]+)\]} $text -> setter

    # Extract reason and duration.
    set reason "Unknown"
    set duration "Unknown"

    regexp -- {\[reason: ([^\]]*)\]} $text -> reason
    regexp -- {\[duration: ([^\]]*)\]} $text -> duration

    # Normalize restriction type.
    switch -- [string tolower $type] {
        shun {
            set type shun
        }
        g-line {
            set type gline
        }
        k-line {
            set type kline
        }
        gz-line {
            set type gzline
        }
    }

    icguard_log "PARSED TYPE=<$type> MASK=<$mask> SETTER=<$setter>"

    if {![icguard_valid_mask $type $mask]} {
        icguard_log "IGNORED: Not a broad IRCCloud mask: $mask"
        return
    }

    # Colored detection notification.
    set message "${icguard_bold}${icguard_red}[string toupper $type] DETECTED${icguard_reset}"
    append message " | Mask: ${icguard_red}${mask}${icguard_reset}"
    append message " | Setter: ${icguard_blue}${setter}${icguard_reset}"
    append message " | Duration: ${icguard_yellow}${duration}${icguard_reset}"
    append message " | Reason: ${icguard_grey}${reason}${icguard_reset}"

    icguard_report $message

    icguard_remove $type $mask
}

# ----------------------------------------------------------
# Channel BAN monitoring
# ----------------------------------------------------------

bind mode - "* +b" icguard_channel_ban

proc icguard_channel_ban {nick uhost hand chan mode target} {

    global icguard_red icguard_blue
    global icguard_reset icguard_bold

    icguard_log "CHANNEL BAN EVENT: $target"

    if {![icguard_valid_mask ban $target]} {
        return
    }

    set setter "$nick!$uhost"

    set message "${icguard_bold}${icguard_red}CHANNEL BAN DETECTED${icguard_reset}"
    append message " | Channel: ${icguard_blue}${chan}${icguard_reset}"
    append message " | Mask: ${icguard_red}${target}${icguard_reset}"
    append message " | Setter: ${icguard_blue}${setter}${icguard_reset}"

    icguard_report $message

    # Remove broad channel ban.
    pushmode $chan -b $target

    set removal "${icguard_green}CHANNEL BAN REMOVAL REQUESTED${icguard_reset}"
    append removal " | Channel: $chan"
    append removal " | Mask: ${icguard_red}${target}${icguard_reset}"

    icguard_report $removal
}

# ----------------------------------------------------------
# Startup
# ----------------------------------------------------------

putlog "=========================================="
putlog "IRCLOUD GUARD LOADED"
putlog "=========================================="

puthelp "PRIVMSG $icguard_ops :IRCCloud Guard successfully loaded."
