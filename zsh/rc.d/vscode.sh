has_cmd code && return

vscode_bin="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
if [ -x "${vscode_bin}" ]; then
    hash code="'${vscode_bin}'"
fi
unset vscode_bin
