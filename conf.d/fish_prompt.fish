
function _git_branch_name
  echo (command git symbolic-ref HEAD 2>/dev/null | sed -e 's|^refs/heads/||')
end

function _is_git_dirty
  echo (command git status -s --ignore-submodules=dirty 2>/dev/null)
end

function fish_prompt
  set fish_greeting
  set -l cyan (set_color -o 0babab)
  set -l red (set_color -o red)
  set -l normal (set_color normal)
  set -l magenta (set_color magenta)
  set -l yellow (set_color -o yellow)
  set -l white (set_color brwhite)

  set -l cwd (pwd | sed -e "s!^$HOME!~!g")
  # output the prompt, left to right:
  if [ "$EUID" = "0" ];
    set cwd (basename $cwd)
    # display host
    echo -n -s $red (uname -n) " "
  else
    # display 'time host user:'
    echo -n -s $cyan (date +%I:%M:%S) " " $normal $magenta (uname -n) " " $yellow (whoami)  " "
  end

  # display the current directory name:
  echo -n -s $white $cwd $normal

  # show git branch and dirty state, if applicable:
  if [ (_git_branch_name) ]
    set -l git_branch '[' (_git_branch_name) ']'

    if [ (_is_git_dirty) ]
      set git_info $red $git_branch "×"
    else
      set git_info $cyan $git_branch
    end
    echo -n -s ' ' $git_info $normal
  end

  # terminate with a nice prompt char:
  if [ "$EUID" = "0" ];
    set indicate '#'
  else
    set indicate '%'
  end
  echo -n -s $normal " $indicate " $normal
end
