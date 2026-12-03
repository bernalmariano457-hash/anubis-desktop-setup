# Anubis Desktop Setup

Launcher estilo "dotfiles": clónalo, corre un script, y tu uConsole (Xfce) queda con:

- Tu imagen de fondo aplicada en **todos** los monitores/espacios de trabajo detectados.
- Un tema de terminal oscuro con acentos dorados (negro `#0a0a0a` + dorado `#e8b64c`), a
  juego con la estética de Anubis, en vez del esquema por defecto de Xfce.
- (Opcional) que el fondo se vuelva a aplicar solo cada vez que inicias sesión gráfica.

## Uso

1. Copia tu(s) imagen(es) de fondo dentro de la carpeta `wallpapers/`
   (acepta `.png`, `.jpg`, `.jpeg`). Si pones varias, usa la primera que encuentre
   alfabéticamente — bórralas o renómbralas si quieres forzar cuál usa.

2. Dale permiso de ejecución y corre el instalador:

   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. Abre una terminal **nueva** de `xfce4-terminal` para ver el tema de colores
   (las que ya tenías abiertas no se actualizan solas).

## Hacer que se re-aplique solo en cada inicio de sesión (opcional)

Si alguna vez el fondo se resetea (por ejemplo tras reinstalar algo del escritorio),
puedes dejar que se reaplique automáticamente al iniciar sesión gráfica:

```bash
chmod +x enable-autostart.sh
./enable-autostart.sh
```

Esto registra una entrada en `~/.config/autostart/` que vuelve a correr
`install.sh` unos segundos después de cada login.

## Estructura

```
anubis-desktop-setup/
├── install.sh                 # aplica fondo + tema de terminal
├── enable-autostart.sh        # (opcional) hace el setup automático en cada login
├── wallpapers/                # pon aquí tus imágenes .png/.jpg
└── config/
    ├── terminalrc              # tema de xfce4-terminal (negro + dorado)
    └── anubis-wallpaper.desktop # entrada de autostart
```

## Cómo subir esto a tu propio GitHub

En tu PC (o aquí mismo si ya tienes `git` configurado con tus credenciales):

```bash
cd anubis-desktop-setup
git init
git add .
git commit -m "Setup inicial de escritorio Anubis"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/anubis-desktop-setup.git
git push -u origin main
```

Después, en la uConsole, solo necesitas:

```bash
git clone https://github.com/TU-USUARIO/anubis-desktop-setup.git
cd anubis-desktop-setup
chmod +x install.sh
./install.sh
```

## Notas

- El script detecta automáticamente cuántos monitores/espacios de trabajo tiene
  configurados Xfce (no hay rutas fijas tipo `monitor0` quemadas en el código),
  así que funciona igual en la pantalla integrada de la uConsole como en un
  monitor externo por HDMI.
- Si cambias de imagen más adelante, solo reemplaza el archivo en `wallpapers/`
  y vuelve a correr `./install.sh`.
