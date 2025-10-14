#######################################################################
#           _ _            _____ _           _   
#     /\   | | |          / ____| |         | |  
#    /  \  | | |__   __ _| |    | |__   __ _| |_ 
#   / /\ \ | | '_ \ / _` | |    | '_ \ / _` | __|
#  / ____ \| | |_) | (_| | |____| | | | (_| | |_ 
# /_/    \_\_|_.__/ \__,_|\_____|_| |_|\__,_|\__|
#
#######################################################################

# anti-cmd-abuse.tcl
# Monitors !seen, !shiko, !quote in #albachat
# Ignores ops from #ops
# Warns on 3rd use, kicks on 4th within 60s

# Track abuse
set cmd_abuse_counts [dict create]

# Commands to monitor
set protected_cmds [list "!seen" "!shiko" "!quote"]

# Limit and window
set cmd_limit 3
set cmd_window 60 ;# seconds

# Bind to public messages
bind pub - * check_cmd_abuse

proc check_cmd_abuse {nick uhost hand chan text} {
    # Only monitor #albachat
    if {[string tolower $chan] ne "#albachat"} {
        return
    }

    set msg [string tolower [string trim $text]]

    # Check if matches protected command
    foreach cmd $::protected_cmds {
        if {[string match "$cmd*" $msg]} {

            # Skip if user is op in #ops
            if {[isop $nick "#ops"]} {
                return
            }

            # Track usage
            set userhost [maskhost $uhost]
            set key "$nick!$userhost"

            if {![dict exists $::cmd_abuse_counts $key]} {
                dict set ::cmd_abuse_counts $key 1
                utimer $::cmd_window [list reset_cmd_count $key]
            } else {
                dict incr ::cmd_abuse_counts $key
            }

            set count [dict get $::cmd_abuse_counts $key]

            if {$count == $::cmd_limit} {
                putserv "PRIVMSG $chan :$nick ju lutem mos i keqperdorni komandat publike."
            } elseif {$count > $::cmd_limit} {
                putserv "PRIVMSG $chan :$nick, you are being kicked for spamming public commands."
                putserv "PRIVMSG $chan :$nick Ju jeni bllokuar per shkak te keqperdorimit te komandave publike"
                putserv "MODE $chan +b *!*@$userhost"
                dict unset ::cmd_abuse_counts $key
            }

            break ;# Exit after first match
        }
    }
}

# Reset count after time
proc reset_cmd_count {key} {
    if {[dict exists $::cmd_abuse_counts $key]} {
        dict unset ::cmd_abuse_counts $key
        putlog "Reset command abuse count for $key"
    }
}

# Extract user@host from hostmask
proc maskhost {uhost} {
    if {[string match "*!*@*" $uhost]} {
        return [join [lrange [split $uhost @] 1 end] @]
    } elseif {[string match "*@*" $uhost]} {
        return [lindex [split $uhost @] 1]
    } else {
        return $uhost
    }
}

# Check if user is op in given channel
proc isop {nick chan} {
    set status [lindex [split [getchanmode $chan $nick] ""] 0]
    return [string match "*o*" $status]
}

putlog "!Public commands protection by DeviL loaded.."
