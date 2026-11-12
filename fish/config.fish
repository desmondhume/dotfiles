if status is-interactive
    # Commands to run in interactive sessions can go here
end

function fish_greeting
end

function fish_prompt
    echo $PWD '> '
end
