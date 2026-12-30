jq "pick($(paste -s -d , paths))" "$1" > preferences.json
