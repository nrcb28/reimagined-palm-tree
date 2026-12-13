<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8"/>
  <xsl:template match="/panel">
    <html lang="es">
      <head>
        <title>Salidas de <xsl:value-of select="@aeropuerto"/></title>
        <style>
          body {font: 1.1rem system-ui; margin: 5%; color: #172f49}
          table {border-collapse: collapse; width: 100%}
          th, td {padding: .8rem; text-align: left; border-bottom: 1px solid #ccd}
          th {background: #173451; color: white}
          caption {padding: 1rem}
        </style>
      </head>
      <body>
        <h1>Salidas de <xsl:value-of select="@aeropuerto"/></h1>
        <table>
          <caption><xsl:value-of select="@fecha"/> · Vuelos registrados: <xsl:value-of select="count(vuelo)"/></caption>
          <thead><tr><th>Vuelo</th><th>Origen</th><th>Destino</th><th>Salida</th><th>Llegada</th><th>Estado</th></tr></thead>
          <tbody>
            <xsl:for-each select="vuelo">
              <xsl:sort select="translate(hora_salida, ':', '')" data-type="number"/>
              <tr>
                <td><xsl:value-of select="@codigo"/></td>
                <td><xsl:value-of select="origen"/></td>
                <td><xsl:value-of select="destino"/></td>
                <td><xsl:value-of select="hora_salida"/></td>
                <td><xsl:value-of select="hora_llegada"/></td>
                <td><xsl:choose><xsl:when test="@estado"><xsl:value-of select="@estado"/></xsl:when><xsl:otherwise>E</xsl:otherwise></xsl:choose></td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
