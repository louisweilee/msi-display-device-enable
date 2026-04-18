# Kit de recuperación para MSI Display Device

Este proyecto es un conjunto de herramientas de recuperación para tarjetas gráficas MSI cuyo panel integrado aparece en Windows como `MSI Display Device` o `USB Display`.

Actualmente incluye dos rutas de reparación:

- `msi-display-device-enable.ps1`
- `fix-msi-lightning-display.ps1`

## Síntomas

Este kit está pensado para sistemas en los que la pantalla integrada de la tarjeta gráfica no funciona como debería.

Casos típicos:

- la pantalla integrada se queda en negro
- Windows deshabilita `MSI Display Device`
- la pantalla integrada aparece como `USB Display`
- el panel de monitorización aparece en el monitor equivocado en lugar de la pantalla de la tarjeta gráfica

## Causa del problema

Estos síntomas no siempre significan que el núcleo de la GPU esté fallando.

En los sistemas afectados, el problema puede aparecer en distintas capas:

- el dispositivo de Windows `MSI Display Device` queda deshabilitado
- el monitor `USB Display` no vuelve a enumerarse correctamente
- el panel de monitorización queda vinculado al monitor principal actual en lugar de quedarse en la pantalla de la tarjeta gráfica

## Archivos incluidos

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`
- `fix-msi-lightning-display.ps1`
- `run-fix-msi-lightning-display.bat`

## Rutas de solución

### 1. Volver a habilitar MSI Display Device

Usa esta opción cuando `MSI Display Device` esté deshabilitado en Windows.

El script:

1. detecta `MSI Display Device`
2. lo habilita si hace falta
3. lo reinicia si ya está en estado OK pero sigue necesitando recuperación

### 2. Recuperar la pantalla de monitorización integrada

Usa esta opción cuando la pantalla de la tarjeta gráfica aparece como `USB Display`, pero el panel de monitorización sale en otro monitor.

El script:

1. comprueba si existe `USB Display`
2. vuelve a enumerarlo si hace falta
3. establece temporalmente `USB Display` como monitor principal
4. restaura el monitor principal original
5. mantiene el panel de monitorización en la pantalla de la tarjeta gráfica

## Requisito

`fix-msi-lightning-display.ps1` necesita `MultiMonitorTool.exe`.

Coloca `MultiMonitorTool.exe` en la misma carpeta que el script antes de ejecutarlo.

## Nota importante de compatibilidad

Este kit **no** fija un USB Instance ID completo de una sola máquina, pero tampoco debe describirse como universalmente compatible con todas las tarjetas del mismo modelo.

Los patrones actuales incluyen:

- `MSI Display Device`
- `USB Display`
- `DISPLAY\AIC010E*`

Si otra tarjeta, versión de firmware, paquete de controladores o variante regional usa otros identificadores de hardware o nombres de monitor, es posible que estos scripts no coincidan con ese sistema.

## Uso

### Cuando MSI Display Device está deshabilitado

Ejecuta:

`run-msi-display-device-enable.bat`

### Cuando el panel de monitorización aparece en el monitor equivocado

Pon `MultiMonitorTool.exe` en la misma carpeta y luego ejecuta:

`run-fix-msi-lightning-display.bat`

## Notas

- Esta no es una herramienta oficial de MSI.
- Está pensada para sistemas en los que la pantalla integrada de MSI aparece en Windows como `MSI Display Device` y/o `USB Display`.
- Úsala bajo tu propia responsabilidad.
