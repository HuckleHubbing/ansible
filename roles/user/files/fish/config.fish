if status is-interactive
# Commands to run in interactive sessions can go here
end
set -g fish_greeting ""
export MAN_POSIXLY_CORRECT=1

# Common Abbreviations
if status is-interactive
    # abbr so they work after sudo
    abbr --add l   --command '' --command sudo 'lsd'
    abbr --add l1  --command '' --command sudo 'lsd -1'
    abbr --add ll  --command '' --command sudo 'lsd -l'
    abbr --add la  --command '' --command sudo 'lsd -A'
    abbr --add lla --command '' --command sudo 'lsd -lhA'
    abbr --add fd  --command '' --command sudo 'fd -H'
    abbr --add z   --command '' --command sudo 'zypper'
    abbr --add zup --command '' --command sudo 'zypper dup'
    abbr --add grepnc --command '' --command sudo 'grep --color=never'
    abbr --add sys --command '' --command sudo 'systemctl'

    # Delete-related: abbr so `sudo rm` also gets -i
    abbr --add mv --command '' --command sudo 'mv -i'
    abbr --add rm --command '' --command sudo 'rm -i'
end

# Other Aliases
alias grep='grep --color=always'
alias rp='exiv2 -F -r %Y%m%d-%H%M%S rename'
alias zomboid-server-start='cd ~/.steam/steam/steamapps/common/Project\ Zomboid\ Dedicated\ Server/; ./start-server.sh -servername ZombieBerries'

# Shortcuts
alias gopci='cd /home/kevin/infosec/pci-dss/'
alias gopciai='cd /home/kevin/infosec/pci-dss/pci-clarity'
alias gotemp='cd /home/kevin/temp/'
alias goweb='cd /home/kevin/technical/websites/'
alias gowebpci='cd /home/kevin/technical/websites/pciclarity.com'

# Mega Backup
set -g vTIME_FORMAT "--time-format=%Y-%m-%d %a %l:%M%P"
set -g vTIME "%Y-%m-%d %a %l:%M %P"
function mbl
    mega-backup -l $argv $vTIME_FORMAT
end
function mbh
    mega-backup -h $argv $vTIME_FORMAT
end
function mblh
    mega-backup -l -h $argv $vTIME_FORMAT
end
