# dotfiles

Gestionados con [GNU Stow](https://www.gnu.org/software/stow/). Cada carpeta de primer nivel es un paquete que replica la estructura relativa a `$HOME`.

| Paquete    | Destino                |
|------------|------------------------|
| `ghostty`  | `~/.config/ghostty`    |
| `noctalia` | `~/.config/noctalia`   |
| `nushell`  | `~/.config/nushell`    |
| `starship` | `~/.config/starship`   |
| `umbriel`  | `~/.config/umbriel`    |
| `zed`      | `~/.config/zed`        |

## Instalación

```sh
git clone <url-del-repo> ~/dotfiles
cd ~/dotfiles
stow -t ~ ghostty noctalia nushell starship umbriel zed
```

Si ya existen configuraciones en `~/.config`, muévelas o bórralas antes; stow no sobrescribe archivos existentes.
Para adoptar los archivos existentes en el repo (sobrescribe la versión del repo): `stow --adopt -t ~ <paquete>`.

## Uso

- Instalar un paquete: `stow -t ~ <paquete>`
- Quitar los enlaces: `stow -D -t ~ <paquete>`
- Re-enlazar (tras añadir/quitar archivos): `stow -R -t ~ <paquete>`

## Notas

- Starship lee su config desde `~/.config/starship/starship.toml` vía `$env.STARSHIP_CONFIG` en `nushell/config.nu`.
- Noctalia tiene dos capas de config ([docs](https://docs.noctalia.dev/noctalia/configuration/)):
  - `~/.config/noctalia/*.toml`: config propia, versionada aquí. Noctalia carga y combina todos los `.toml` de esa carpeta.
  - `~/.local/state/noctalia/settings.toml`: cambios hechos desde la interfaz. No se versiona y tiene prioridad sobre lo anterior.
  Para pasar cambios de la interfaz al repo: `noctalia config export --credentials omit` y copiar lo que interese a los `.toml` de `~/.config/noctalia`.
- La cuenta CalDAV está en `noctalia/.config/noctalia/caldav.toml`, que está en `.gitignore`. En una máquina nueva hay que crearlo a mano:

  ```toml
  [calendar.account.personal_calendar]
  type = "caldav"
  name = "Personal"
  provider = "custom"
  server_url = "http://servidor:puerto/dav.php/"
  username = "usuario"
  credential_source = "secret-service"
  calendars = []
  color = "primary"
  ```
