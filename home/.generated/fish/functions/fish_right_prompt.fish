function fish_right_prompt
    set -l node_version ""
    if command -q node
        set node_version (node --version)
    end

    set -l statuscolor (set_color -o $fish_color_end)
    set -l node_version "$statuscolor$node_version"
    echo -n -s $node_version
end
