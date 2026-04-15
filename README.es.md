# Utilidad para habilitar MSI Display Device

Una pequeña utilidad de recuperación para tarjetas gráficas MSI con una pantalla integrada expuesta en Windows como `MSI Display Device`.

Este script comprueba si `MSI Display Device` está deshabilitado y, si es así, intenta habilitarlo de nuevo.

## Síntomas

Esta utilidad está pensada para sistemas en los que la pantalla integrada de la tarjeta gráfica se queda en negro o deja de funcionar porque el dispositivo correspondiente en Windows aparece deshabilitado.

Los signos habituales incluyen:

- La pantalla integrada de la tarjeta gráfica se queda en negro
- En Windows aparece `MSI Display Device`
- El estado del dispositivo figura como `Disabled`
- `pnputil` o el Administrador de dispositivos muestran que el dispositivo de pantalla MSI no está habilitado

## Causa del problema

En este tipo de casos, el problema no implica necesariamente un fallo del núcleo de la GPU.

En algunos sistemas, el dispositivo USB asociado a la pantalla integrada de MSI sigue presente en Windows, pero termina en estado deshabilitado. Mientras ese dispositivo no se vuelva a habilitar, la pantalla integrada puede permanecer en negro.

## Solución

Este proyecto ofrece el siguiente método de recuperación:

1. Detectar `MSI Display Device`
2. Verificar que coincide con el patrón esperado del dispositivo USB de pantalla de MSI
3. Comprobar si el dispositivo está deshabilitado
4. Si lo está, volver a habilitarlo con `pnputil /enable-device`
## Nota importante de compatibilidad

Esta utilidad **no** fija un Instance ID USB completo de una sola máquina, pero tampoco debe describirse como universalmente compatible con todas las tarjetas del mismo modelo.

Actualmente el script busca dispositivos que cumplan todas estas condiciones:

- `FriendlyName = MSI Display Device`
- `Class = Display`
- `InstanceId like USB\VID_0DB0&PID_7881&MI_00*`

Eso significa que está pensada para sistemas que exponen la pantalla integrada de MSI mediante el mismo patrón de dispositivo USB de pantalla.

Si otra tarjeta, versión de firmware, paquete de controladores o variante regional utiliza un identificador de hardware, identificador de interfaz o nombre de dispositivo distinto, este script podría no coincidir con ese sistema.

## Archivos incluidos

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`

## Qué hace el script

- Busca `MSI Display Device`
- Confirma que el dispositivo pertenece a la clase de pantalla esperada y al patrón USB previsto
- Comprueba si el dispositivo está deshabilitado
- Ejecuta `pnputil /enable-device` solo sobre el dispositivo coincidente

## Uso

1. Coloca ambos archivos en la misma carpeta.
2. Ejecuta `run-msi-display-device-enable.bat`.

## Notas

- Esta no es una herramienta oficial de MSI.
- Está pensada para sistemas en los que la pantalla integrada de MSI aparece en Windows como `MSI Display Device`.
- Úsala bajo tu propia responsabilidad.

