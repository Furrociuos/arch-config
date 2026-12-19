function dcli
    if test "$argv[1]" = edit
        command yazi ~/.config/dcli   # <- whatever you want clean to run instead
    else if test "$argv[1]" = update
        yes "" | command dcli update --no-hooks $argv[2..-1]
        protonplus update all
    else
        command dcli $argv
    end
end
