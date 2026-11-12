# Monochrome theme: everything in the terminal's default color,
# told apart by style instead of hue.
if status is-interactive
    # Command line
    set -g fish_color_normal normal
    set -g fish_color_command normal --bold
    set -g fish_color_keyword normal --bold
    set -g fish_color_param normal
    set -g fish_color_option normal
    set -g fish_color_quote normal
    set -g fish_color_redirection normal
    set -g fish_color_operator normal
    set -g fish_color_escape normal
    set -g fish_color_end normal
    set -g fish_color_valid_path normal
    set -g fish_color_comment normal --italics
    set -g fish_color_error normal --underline=curly
    set -g fish_color_autosuggestion normal --dim
    set -g fish_color_cancel normal --reverse

    # Selection and search
    set -g fish_color_selection normal --reverse
    set -g fish_color_search_match normal --reverse
    set -g fish_color_history_current normal --bold

    # Prompt pieces
    set -g fish_color_cwd normal
    set -g fish_color_cwd_root normal --bold
    set -g fish_color_user normal
    set -g fish_color_host normal
    set -g fish_color_host_remote normal
    set -g fish_color_status normal --bold

    # Tab-completion menu
    set -g fish_pager_color_progress normal --reverse
    set -g fish_pager_color_prefix normal --bold --underline
    set -g fish_pager_color_completion normal
    set -g fish_pager_color_description normal --italics
    set -g fish_pager_color_selected_background --reverse
    set -g fish_pager_color_selected_prefix normal --bold --underline --reverse
    set -g fish_pager_color_selected_completion normal --reverse
    set -g fish_pager_color_selected_description normal --italics --reverse
end
