if set -q FISH_DEBUG
    echo (status --current-filename)
end

if status is-interactive
    setenv FZF_DEFAULT_OPTS "--height 100% --layout=reverse"
    setenv FZF_CTRL_T_OPTS "--preview 'fzf-script-preview {}'"
    setenv FZF_ALT_C_OPTS "--preview 'fzf-script-preview {}'"
    setenv FZF_ALT_C_COMMAND fzf-script-dirs
    setenv FZF_COMPLETION_OPTS "--preview 'fzf-script-preview {}'"
    setenv FZF_DEFAULT_OPTS "$FZF_DEFAULT_OPTS""\
     --color=bg+:#{{base01_hex}},bg:#{{base00_hex}},spinner:#{{base0C_hex}},hl:#{{base0D_hex}}""\
     --color=fg:#{{base04_hex}},header:#{{base0D_hex}},info:#{{base0A_hex}},pointer:#{{base0C_hex}}""\
     --color=marker:#{{base0C_hex}},fg+:#{{base06_hex}},prompt:#{{base0A_hex}},hl+:#{{base0D_hex}}"
end
