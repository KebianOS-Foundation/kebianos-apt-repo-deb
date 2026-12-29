# kebianos-apt-repo

Este repositorio contiene el código fuente del paquete Debian `kebianos-apt-repo`. **El paquete configura APT en el equipo cliente; no contiene ni aloja por sí mismo el archivo completo del repositorio.**

## Qué instala

- La fuente DEB822 de KebianOS: `https://apt.kebianos.com`, suite `penguin`, componente `main`.
- La clave pública del archivo de KebianOS bajo `/usr/share/keyrings/` y la opción `Signed-By` para limitar esa clave a la fuente correspondiente.
- La fuente y la clave del repositorio de ONLYOFFICE Desktop Editors.
- Preferencias APT para seleccionar las versiones de kernel de Trixie Backports cuando esa fuente está habilitada.

La suite `penguin` identifica el archivo de KebianOS; Debian base de la distribución es Trixie. La preferencia de versiones no habilita por sí sola el repositorio de backports: el sistema también debe tener configurada la fuente `trixie-backports`.

## Compilar el paquete

En Debian, instala las herramientas de empaquetado (`build-essential`, `devscripts` y `debhelper`) y ejecuta:

```sh
make build
```

El objetivo copia `debian/`, `etc/` y `usr/` a un directorio temporal y llama a `debuild`. Para borrar los resultados generados:

```sh
make clean
```

## Instalar

Instala únicamente un `.deb` obtenido de una fuente oficial y confiable del proyecto. Después de instalar o actualizar la configuración APT, actualiza los índices:

```sh
sudo apt update
```

No importes claves con `apt-key`; el paquete usa archivos de keyring y `Signed-By`. La configuración de ONLYOFFICE añade un repositorio externo sujeto a las condiciones y políticas de su proveedor.
