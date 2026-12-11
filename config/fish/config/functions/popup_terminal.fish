function popup_terminal
    argparse "w/width=" "h/height=" "f/function=" -- $argv

    ghostty \
        --class=jaminthorns.popup-terminal \
        --gtk-custom-css={{git rev-parse --show-toplevel}}/config/ghostty/popup-styles.css \
        --font-size=14 \
        --window-decoration=none \
        --window-padding-x=16 \
        --window-padding-y=16 \
        --window-padding-balance=true \
        --window-width=$_flag_width \
        --window-height=$_flag_height \
        --command="fish -i -c $_flag_function"
end
