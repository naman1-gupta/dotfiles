export LANG=en_US.UTF-8

export LC_ALL=en_US.UTF-8
export DISABLE_AUTO_UPDATE=true



zstyle ':omz:plugins:nvm' lazy yes

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8


#export NVM_DIR="$HOME/.nvm"
#[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
#[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


export GO111MODULE=auto
export GOPATH='/Users/naman/code/gocode/'
export GOENV='development'
export PATH=$PATH:$GOPATH/bin


alias zrc="vim ~/.zshrc"
alias lz="source ~/.zshrc"
alias cdml="cd ~/dev/work/ml"
alias swf="ssh -i ~/.ssh/deep-thought -p 2006 opc@wp-test.watchflix.group"
alias k="kubectl"    
alias kpf="k port-forward"
alias kpa="k get pods --all-namespaces"
alias kns="kubens"
alias kcd="kubectx argocd && k port-forward svc/argocd-server 8081:80 -n argocd"
alias kcx="kubectx"
alias vrc="vim ~/.vimrc"
alias vplug="vim ~/.vimrc.plug"
alias nim="nvim"
alias kcreate="cat <<EOF | k apply -f -"
alias du="dua"
alias paws="aws --profile default"
alias saws="aws --profile admin-stage"
alias vactivate=". venv/bin/activate"

tfrm() {
	if [ $# -eq 1 ]
	then	
		terraform state rm $(terraform state list | grep $1)
	fi
	if [ $# -eq 2 ]
	then
		terraform state list | grep $1
	fi
}

mitm() {
	export HTTP_PROXY=127.0.0.1:8080
	export HTTPS_PROXY=127.0.0.1:8080
	export http_proxy=127.0.0.1:8080
	export https_proxy=127.0.0.1:8080
}

sproxy() {	
	unset http_proxy
	unset https_proxy
	unset HTTP_PROXY
	unset HTTPS_PROXY
}


#PS1 Customization https://github.com/jonmosco/kube-ps1
export KUBE_PS1_SYMBOL_USE_IMG=false
export KUBE_PS1_CTX_COLOR='yellow'
export KUBE_PS1_SYMBOL_DEFAULT=' \u2638 '
export KUBE_PS1_SEPARATOR=''
#export RPROMPT='$(kube_ps1)'
#export KUBE_PS1_DIVIDER=':'
export KUBE_PS1_SUFFIX=' )'
#source "/opt/homebrew/opt/kube-ps1/share/kube-ps1.sh"

#PS1='$(kube_ps1)'$PS1


export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export PATH="${PATH}:${HOME}/.local/bin/"


# Persist color scheme on terminal reboot
(cat ~/.cache/wal/sequences &)
cat ~/.cache/wal/sequences
source ~/.cache/wal/colors-tty.sh
alias ibrew="arch -x86_64 /opt/homebrew/bin/brew"


export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"

export PATH="/opt/homebrew/opt/postgresql@13/bin:$PATH"
export EKSCTL_ENABLE_CREDENTIAL_CACHE=1


# bun completions
# [ -s "/Users/naman/.bun/_bun" ] && source "/Users/naman/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export HOMEBREW_NO_AUTO_UPDATE=1

unsetopt HIST_VERIFY
setopt NO_HIST_VERIFY
. "$HOME/.local/bin/env"
