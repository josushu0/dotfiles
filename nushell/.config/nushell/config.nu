use std/util "path add"

# config
$env.config.show_banner = false

# variables
$env.STARSHIP_CONFIG = $env.HOME + '/.config/starship/starship.toml'
$env.EDITOR = 'zed --wait'
$env.WONDERFUL_TOOLCHAIN = '/opt/wonderful'
$env.BLOCKSDS = '/opt/wonderful/thirdparty/blocksds/core'
$env.BLOCKSDSEXT = '/opt/wonderful/thirdparty/blocksds/external'
$env.DLDITOOL = '/opt/wonderful/thirdparty/blocksds/core/tools/dlditool/dlditool'
path add ~/.composer/vendor/bin
path add '~/.spin/bin'
path add '~/.local/bin/flutter/bin'
path add '~/.local/bin/'
path add '/opt/wonderful/bin'
path add '~/.local/share/JetBrains/Toolbox/scripts'

# starship
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

# zoxide
source ~/.zoxide.nu

# fnm
if not (which fnm | is-empty) {
    ^fnm env --json | from json | load-env

    $env.PATH = $env.PATH | prepend ($env.FNM_MULTISHELL_PATH | path join (if $nu.os-info.name == 'windows' {''} else {'bin'}))
    $env.config.hooks.env_change.PWD = (
        $env.config.hooks.env_change.PWD? | append {
            condition: {|| ['.nvmrc' '.node-version', 'package.json'] | any {|el| $el | path exists}}
            code: {|| ^fnm use --install-if-missing --silent-if-unchanged}
        }
    )
}
