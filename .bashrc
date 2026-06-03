#
# ~/.bashrc
#

#vim 
alias vi="vim"
#cuda
export CUDA_HOME=/opt/cuda
export PATH=$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:$LD_LIBRARY_PATH


#flutter
export PATH="$HOME/develop/flutter/bin:$PATH"

#spotify
#alias spotify="flatpak run com.spotify.Client &"

#alias for the vesktop (discord client)
alias vesktop="flatpak run dev.vencord.Vesktop &"
alias discord="flatpak run dev.vencord.Vesktop &"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
export PATH="$HOME/.local/bin:$PATH"
