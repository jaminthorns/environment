# Completion for custom Git commands.

complete -c git-todo -f
complete -c git-todo -k -a "(__fish_git_refs)" -n __fish_is_first_arg

complete -c git-onto -f
complete -c git-onto -k -a "(__fish_git_refs)" -n __fish_is_first_arg
complete -c git-onto -s c -l create-branch -r -d "Create a new branch"

complete -c git-purge-branch -f
complete -c git-purge-branch -k -a "(__fish_git_refs)" -n __fish_is_first_arg

complete -c git-branch-range -f
complete -c git-branch-range -k -a "(__fish_git_commits)" -n __fish_is_first_arg
complete -c git-branch-range -s t -l target -r -d "Target ref that branch is merged into" -a "(__fish_git_refs)"

complete -c git-handoff -f
complete -c git-handoff -a pause -d "Pause work by pushing to new handoff" -n __fish_is_first_arg
complete -c git-handoff -a resume -d "Resume work by pulling from existing handoff" -n __fish_is_first_arg

complete -c git-ibranch -w "git branch"
complete -c git-ibranch -s l -l log-options -r -d "Options for the 'git log' view"

complete -c git-idiff -w "git diff"

complete -c git-ilog -w "git log"
complete -c git-ilog -s s -l show-options -r -d "Options for the 'git show' view"

complete -c git-ishow -w "git show"

complete -c git-istash -w "git stash list"
complete -c git-istash -s s -l show-options -r -d "Options for the 'git show' view"

complete -c git-iworktree -w "git worktree list"
complete -c git-iworktree -s s -l status-options -r -d "Options for the 'git status' view"
