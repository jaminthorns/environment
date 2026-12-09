function select_project
    set projects_path "$HOME/.config/Code/User/globalStorage/alefragnani.project-manager/projects.json"
    set projects (jq -r ".[] | [.name, .rootPath] | @tsv" $projects_path)

    set selected_project (string split \t -f 1 $projects | fzf --border=thinblock --input-border=bottom --prompt=(render_prompt Projects))

    if test $status -eq 0
        code (string match -r -e "^$selected_project" $projects | string split \t -f 2)
    end
end
