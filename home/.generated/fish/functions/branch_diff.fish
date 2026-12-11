function branch_diff
    git log ( echo $argv[2] || echo 'main' )..(echo $argv[1]) --full-diff -p
end
