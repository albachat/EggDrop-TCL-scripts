
#
# Phone Number Protection
# Channel: #albachat
# Network: Zemra
#

set phoneban_channel "#albachat"
set phoneban_reason "Mos publikoni numra telefoni ne publik!"
set phoneban_time 60

bind pubm - * phoneban_check

proc phoneban_check {nick uhost hand chan text} {
    global phoneban_channel phoneban_reason phoneban_time

    # Only monitor #albachat
    if {![string equal -nocase $chan $phoneban_channel]} {
        return
    }

    # Ignore bot owners
    if {[matchattr $hand n]} {
        return
    }

    # Detect phone numbers
    set pattern {(^|[^0-9])(\+?[0-9][0-9 ()-]*[0-9])($|[^0-9])}

    if {![regexp -- $pattern $text -> before number after]} {
        return
    }

    # Require at least 8 digits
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

    # Ban user for 60 minutes
    newchanban $chan $banmask PhoneBan $phoneban_reason $phoneban_time

    # Kick user
    putserv "KICK $chan $nick :$phoneban_reason"

    putlog "PHONEBAN: $nick banned in $chan ($banmask)"
}

putlog "Phone number protection loaded for #albachat (Zemra)"
