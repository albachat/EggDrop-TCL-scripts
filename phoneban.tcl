#
# Phone Number Protection
# Channel: #albachat
# Network: Zemra
# Eggdrop: 1.10.2
#

set phoneban_channel "#albachat"
set phoneban_reason "Mos publikoni numra telefoni ne publik!"
set phoneban_time 60

# Detect phone numbers
bind pubm - * phoneban_check

proc phoneban_check {nick uhost hand chan text} {
    global phoneban_channel phoneban_reason phoneban_time

    # Only monitor #albachat
    if {![string equal -nocase $chan $phoneban_channel]} {
        return
    }

    # Ignore bot owners and channel owners
    if {[matchattr $hand n|n $chan]} {
        return
    }

    # Ignore channel operators
    if {[isop $nick $chan]} {
        return
    }

    # Match phone numbers with at least 8 digits
    set pattern {(^|[^0-9])(\+?[0-9][0-9 ()-]*[0-9])($|[^0-9])}

    if {![regexp -- $pattern $text -> before number after]} {
        return
    }

    # Count actual digits
    set digits [regexp -all {[0-9]} $number]

    if {$digits < 8} {
        return
    }

    # Extract ident and hostname
    if {![regexp {^([^@]+)@(.+)$} $uhost -> ident host]} {
        return
    }

    # Create ban mask
    set banmask "*!${ident}@${host}"

    # Apply 60-minute channel ban
    newchanban $chan $banmask PhoneBan $phoneban_reason $phoneban_time

    # Kick offending user
    putserv "KICK $chan $nick :$phoneban_reason"

    putlog "PHONEBAN: $nick banned in $chan ($banmask)"
}

putlog "Phone number protection loaded for #albachat (Zemra)"
