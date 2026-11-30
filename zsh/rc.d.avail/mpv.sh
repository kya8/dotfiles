_mpv_path="/Applications/mpv.app/Contents/MacOS/mpv"
! has_cmd mpv && [ -x "$_mpv_path" ] && hash mpv="$_mpv_path"
unset _mpv_path
