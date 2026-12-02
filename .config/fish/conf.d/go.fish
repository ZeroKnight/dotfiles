#
# Golang stuff
#

set -gx GOPATH $HOME/.local/opt/go

if test -d $GOPATH/bin
    fish_add_path $GOPATH/bin
end
