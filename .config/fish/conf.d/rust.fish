#
# Rust stuff
#

set -gx CARGO_HOME $HOME/.local/opt/cargo
set -gx RUSTUP_HOME $HOME/.local/opt/rustup

if test -d $CARGO_HOME/bin
    fish_add_path $CARGO_HOME/bin
end
