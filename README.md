# Ejercicios de XML y DTD

## Panel de vuelos

[El XML](panel_vuelos.xml) contiene los datos, [el DTD](panel.dtd) define la estructura y [la plantilla XSLT](panel.xsl) genera una tabla HTML por hora de salida.

Con las utilidades xmllint y xsltproc instaladas, ejecuta desde esta carpeta

```sh
xmllint --nonet --valid --noout panel_vuelos.xml
xsltproc --nonet -o salidas.html panel.xsl panel_vuelos.xml
```

Abre `salidas.html`. El vuelo V22 de las 9:30 debe preceder a V23 de las 10:15. Invierte los elementos en una copia del XML y comprueba que el resultado mantiene el orden. Repite un código y comprueba que el validador detecta el ID duplicado.
