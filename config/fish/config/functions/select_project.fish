function select_project
    set projects_path "$HOME/.config/Code/User/globalStorage/alefragnani.project-manager/projects.json"
    set projects (jq -r ".[] | [.name, .rootPath] | @tsv" $projects_path)

    set theme_override "entry { placeholder: \"Open a project...\"; }"
    set project_names (string split \t -f 1 $projects)
    set selected_project (string split \t -f 1 $projects | rofi -dmenu -normal-window -theme-str $theme_override)

    if test $status -eq 0
        code (string match -r -e "^$selected_project" $projects | string split \t -f 2)
    end
end
