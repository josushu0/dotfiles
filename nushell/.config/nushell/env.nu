zoxide init nushell | save -f ~/.zoxide.nu

# pnpm
$env.PNPM_HOME = ($env.HOME | path join ".local/share/pnpm")
$env.PATH = ($env.PATH | split row (char esep) | prepend ($env.PNPM_HOME | path join "bin") )
# pnpm end
