# CeleriOS Pacman Repository

Repositorio oficial de paquetes para **CeleriOS** (basado en Arch Linux / `x86_64`).

## 📦 Paquetes incluidos
- **`celerios-system` (`1.0-1`)**: Configuración base y componentes esenciales del sistema CeleriOS.

## 🚀 Cómo agregar este repositorio en Arch Linux / CeleriOS

1. Abre el archivo de configuración de `pacman`:
   ```bash
   sudo nano /etc/pacman.conf
   ```

2. Agrega las siguientes líneas al final del archivo:
   ```ini
   [celerios]
   SigLevel = Optional TrustAll
   Server = https://githubusercontent.com\$arch
   ```

3. Sincroniza los repositorios e instala el paquete base:
   ```bash
   sudo pacman -Sy celerios-system
   ```
