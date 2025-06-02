#
# abbrs
#

set -q MY_ABBRS_INITIALIZED; and return

abbr -a -- - 'cd -'
abbr -a -- vim nvim
abbr -a -- py python3

# single key
abbr -a -- c clear
abbr -a -- h history
abbr -a -- l 'ls -UF'

# better ls
abbr -a -- ll 'ls -lah'
abbr -a -- ldot 'ls -ld .*'
abbr -a -- lsa 'ls -aGF'

# quick nav
abbr -a -- fconf 'cd $__fish_config_dir'

# git
abbr -a -- ga 'git add'
abbr -a -- gcl 'git clone'
abbr -a -- gcm 'git commit -m'
abbr -a -- gco 'git checkout'
abbr -a -- gcb 'git checkout -b '
abbr -a -- glg 'git log'
abbr -a -- glog git\ log\ --graph\ --pretty=\'\%Cred\%h\%Creset\ -\%C\(auto\)\%d\%Creset\ \%s\ \%Cgreen\(\%ad\)\ \%C\(bold\ blue\)\<\%an\>\%Creset\'\ --date=short
abbr -a -- gpll 'git pull'
abbr -a -- gpsh 'git push'
abbr -a -- gsh 'git stash'
abbr -a -- gst 'git status -sb'
abbr -a -- gwhoami 'echo "user.name:" (git config user.name) && echo "user.email:" (git config user.email)'
abbr -a -- lg lazygit

# kubernetes
abbr -a -- k kubectl

# no need to run over-and-over
set -g MY_ABBRS_INITIALIZED true
