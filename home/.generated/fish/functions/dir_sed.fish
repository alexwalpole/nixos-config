function dir_sed
    find (echo $argv[1]) -type f -exec sed -i '' -e '(echo $argv[2])' {} \;
end
