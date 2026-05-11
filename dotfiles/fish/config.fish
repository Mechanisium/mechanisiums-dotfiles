source /usr/share/cachyos-fish-config/cachyos-config.fish


function y
    set -Ux EDITOR "nvim"
    set -Ux VISUAL "nvim"
    set -l tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file=$tmp
    set cwd (cat -- $tmp)
    if test -n "$cwd" -a "$cwd" != "$PWD"
        cd -- $cwd
        commandline -f repaint   # this refreshes your fish prompt instantly
    end
    rm -f -- $tmp
end



# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
