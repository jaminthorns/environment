temp_path=$(mktemp)

jq --compact-output --slurpfile values preferences.json "
  reduce (\$values[0] | path($(paste -s -d , paths))) as \$path
    (.; setpath(\$path; \$values[0] | getpath(\$path)))
" "$1" > "$temp_path"

mv "$temp_path" "$1"
