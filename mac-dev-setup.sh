#!/bin/bash

set -e

# usage
usage(){
    echo ""
    echo "$0 [  [-i|--install] | [-u|--upgrade]  ]"
    echo ""
    exit 1
}

# helper function for installing a package via brew
brew_pkg(){
    if brew ls --versions $1 > /dev/null; then
        brew upgrade $1
    else
        brew install $1
    fi
}

# helper function for installing a package via brew cask
brew_cask(){
    brew install --cask $1
}

# helper function for installing a package via brew tap
brew_tap(){
    local TAP=$1
    local PKG=$2
    brew tap $TAP
    brew_pkg $PKG
}

# Main
key="$1"

case $key in
    -i|--install)
    MODE="install"
    ;;
    -u|--upgrade)
    MODE="upgrade"
    ;;
    *)
    usage
    ;;
esac

# tests for a GitHub Personal Access Token (PAT) for use against their API
[[ -e ~/.config/brew_gh_token ]] && export HOMEBREW_GITHUB_API_TOKEN=$(cat ~/.config/brew_gh_token)

## Temporarily disable gatekeeper to prevent installations from failing
#sudo spctl --status
#sudo spctl --global-disable
#sudo spctl --status
## REF: https://derflounder.wordpress.com/2024/09/23/spctl-command-line-tool-no-longer-able-to-manage-gatekeeper-on-macos-sequoia/

# Speed up keypresses
# https://apple.stackexchange.com/questions/10467/how-to-increase-keyboard-key-repeat-rate-on-os-x
defaults write -g InitialKeyRepeat -int 10 # normal minimum is 15 (225 ms)
defaults write -g KeyRepeat -int 1 # normal minimum is 2 (30 ms)

# Install homebrew if it's not already installed
type brew &> /dev/null || /usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

if [ "$MODE" == "upgrade" ]; then
    brew update
    brew cleanup
    brew update-reset
fi

# Install packages
BREW_PKGS=(
  #amphetamine
  ansible
  argocd
  arping
  asciinema
  asciiquarium
  asitop
  aspell
  atuin
  aws-shell
  awscli
  awslogs
  aws/tap/eks-anywhere
  aview
  bandwhich
  bash
  bash-completion
  bash-git-prompt
  bat
  btop
  binutils
  blueutil
  bpytop
  brew-cask-completion
  broot
  bruno-cli
  cdrtools
  chart-testing
  cheat
  cloudflare-wrangler
  cmatrix
  #consul
  coreutils
  cowsay
  croc
  #coursier
  ctop
  curl
  curlie
  datamash
  delta # git-delta
  deno
  derailed/popeye/popeye
  diffutils
  direnv
  dive
  dnsglobe
  #docker-credential-helper
  #dog # deprecated in brew, use doge - not in brew yet
  duf
  dust
  ed
  envv
  exiftool
  expect
  eza
  fastfetch
  fd
  fend
  ffmpeg
  figlet
  findutils
  fortune
  fzf
  gawk
  #gcal
  gh
  glab
  #DEP jmainguy/tap/ghreport
  jfrog-cli
  jnv
  gifsicle
  gist
  git
  git-crypt
  git-extras
  gitlogue
  ghostty
  glances
  #glide
  glow
  gnu-indent
  gnu-sed
  gnu-tar
  gnu-time
  gnu-units
  gnu-which
  gnuplot
  gnutls
  go
  gogcli
  goreleaser
  govc
  gpg
  gping
  grep
  grex
  gzip
  haste-client
  helm
  honker
  htop
  httpie
  hub
  hunk
  hyperfine
  icdiff
  iftop
  imagemagick
  ipcalc
  iperf3
  iproute2mac
  irssi
  jd
  jid
  jp
  jq
  k9s
  karabiner-elements
  kata
  keepassc
  kind
  kondo
  krew
  kluctl/tap/kluctl
  kubeconform
  kubectl
  argoproj/tap/kubectl-argo-rollouts
  kubectx
  #kube-score/tap/kube-score
  kubespy
  lastpass-cli
  lazydocker
  lazygit
  lazy-tmux
  less
  libyang
  lilypond
  lima
  livebook-cli
  llmfit
  lolcat
  #mplayer
  #macdown #DEP
  mactop
  mcfly
  mole
  mtr
  multipass
  #neofetch
  nats
  network-doctor
  nmap
  nvm
  nvtop
  ocm
  openkermit
  openssl
  openshift-cli
  oxker
  oxvg
  p7zip
  hashicorp/tap/packer
  podman
  podman-compose
  procs
  psgrep
  pstree
  psutils
  pv
  python3
  readline
  rig
  rclone
  ripgrep
  rdp/homebrew-openssh-gssapi
  rustup
  rtk
  screen
  sipp
  sipsak
  skopeo
  #speedtest-cli (replaced by ookla's version)
  socat
  sshs
  stern
  stress
  synergy-core
  task
  hashicorp/tap/terraform
  tealdeer
  terraform
  terraform_landscape
  tfenv
  thefuck
  #tldr # replaced with tealdeer
  tmux
  toilet
  tree
  usbtree
  util-linux
  uv
  visidata
  #vagrant-completion
  #vault
  wakeonlan
  watch
  wdiff
  wget
  wireguard-tools
  wireshark # maybe cask this later? ... homebrew/cask/wireshark
  worktrunk
  wrk
  xh
  #youtube-dl
  yt-dlp
  yq
  zoxide
)
for pkg in ${BREW_PKGS[@]};do brew_pkg $pkg;done

# Install casks
BREW_CASKS=(
  antigravity-cli # replaced gemini-cli (deprecated 2026-12-18)
  balenaetcher
  bettercapture
  bruno
  calibre
  canario
  caskhub
  #clamxav # - disabling never use it (07/26/2025)
  claude-code
  clipy
  codex
  discord
  #docker
  #docker-toolbox
  fing
  firefox
  font-fira-code-nerd-font
  font-nexon-bazzi
  font-nexon-lv2-gothic
  font-nexon-maplestory
  gitify
  #google-chrome
  headroom
  hey
  hey-desktop
  itsycal
  joplin
  keybase
  keycastr
  losslesscut
  macvim-app
  #milkman # - disabled 2026-11-06: Gatekeeper check failed, untrusted tap (warmuuh/milkman)
  moonlight
  notunes
  #nomad
  openvpn-connect
  pingplotter
  podman-desktop
  #postman
  rectangle
  sdformatter
  shottr
  #slack
  sonic-visualiser
  temurin
  thaw
  textream
  transmit
  #vagrant # - disabling never use it (07/26/2025)
  #virtualbox
  #virtualbox-extension-pack
  visual-studio-code
  vlc
)
for cask in ${BREW_CASKS[@]};do brew_cask $cask;done

# Install taps
# FORMAT: <tap_url_or_github_repo>,<pkg_name>
BREW_TAPS=(
  drone/drone,drone
  jmespath/jmespath,jp
  johanhaleby/kubetail,kubetail
  jeffreywildman/homebrew-virt-manager,virt-viewer
  #instrumenta/instrumenta,kubeval
  hakky54/homebrew-apps/crip,crip
  #robusta-dev/homebrew-krr,krr # - wasn't working 07/26/2025
  teamookla/speedtest,speedtest
)
for tap in ${BREW_TAPS[@]};do
  TAP=$(echo $tap | cut -d, -f1)
  PKG=$(echo $tap | cut -d, -f2)
  brew_tap $TAP $PKG
done

# Install gh extensions
GH_EXTENSIONS=(
  dlvhdr/gh-dash
  dlvhdr/gh-enhance
)
for ext in ${GH_EXTENSIONS[@]};do gh extension install $ext 2>/dev/null || true;done

if [ "$MODE" == "install" ]; then
    # Make sure you get all the PATH elements into ~/.bash_profile.
    # You may still need to manually tweak things to your liking.
    echo 'PATH="/usr/local/opt/coreutils/libexec/gnubin:/usr/local/opt/binutils/bin:/usr/local/opt/gettext/bin:/usr/local/opt/gnu-getopt/bin:/usr/local/opt/ed/libexec/gnubin:/usr/local/opt/findutils/libexec/gnubin:/usr/local/opt/gnu-indent/libexec/gnubin:/usr/local/opt/gnu-sed/libexec/gnubin:/usr/local/opt/gnu-tar/libexec/gnubin:/usr/local/opt/gnu-which/libexec/gnubin:/usr/local/opt/grep/libexec/gnubin:${HOME}/Library/Python/3.7/bin:$PATH"' >> ~/.bash_profile_path_gnu

    # Add our shiny new shell to the list of approved shells in macOS
    # REF: https://apple.stackexchange.com/questions/224511/how-to-use-bash-as-default-shell
    grep -q "$(brew --prefix)/bin/bash" /etc/shells || echo "$(brew --prefix)/bin/bash" | sudo tee -a /etc/shells

    # Switch to our new shell permanently
    chsh -s $(brew --prefix)/bin/bash

    # I'm too good to constantly type my password ...
    ME=$(whoami)
    echo "$ME   ALL = (ALL) NOPASSWD:ALL" | sudo tee -a /private/etc/sudoers.d/$ME
    sudo chmod 0400 /private/etc/sudoers.d/$ME
fi

# Re-enable gatekeeper
##sudo spctl --global-enable
sudo spctl --add /Applications/Visual\ Studio\ Code.app
#sudo spctl --add /Applications/VirtualBox.app

if [ "$MODE" == "install" ]; then
    # Add git bash-completion to shell profile
    echo '[[ -r "$(brew --prefix)/etc/bash_completion.d/git-completion.bash" ]] && . "$(brew --prefix)/etc/bash_completion.d/git-completion.bash"' >> ~/.bash_profile

    # Add fancy bash prompt when in git repos
    cat <<'    GIT' >> ~/.bash_profile
    if [ -f "$(brew --prefix)/opt/bash-git-prompt/share/gitprompt.sh" ]; then
      __GIT_PROMPT_DIR=$(brew --prefix)/opt/bash-git-prompt/share
      GIT_PROMPT_ONLY_IN_REPO=1
      source "$(brew --prefix)/opt/bash-git-prompt/share/gitprompt.sh"
    fi
    GIT

    # Turn off scrollbars in Terminal.app
    defaults write com.apple.Terminal AppleShowScrollBars -string WhenScrolling
    # Enable finder all files
    #   - https://setapp.com/how-to/show-hidden-files-on-mac
    defaults write com.apple.finder ApplyShowAllFiles TRUE
    killall Finder
fi
