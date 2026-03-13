<?xml version="1.0" encoding="utf-8"?><!-- DWXMLSource="GameSceneReleases.xml" --><!DOCTYPE xsl:stylesheet  [
	<!ENTITY nbsp   "&#160;">
	<!ENTITY copy   "&#169;">
	<!ENTITY reg    "&#174;">
	<!ENTITY trade  "&#8482;">
	<!ENTITY mdash  "&#8212;">
	<!ENTITY ldquo  "&#8220;">
	<!ENTITY rdquo  "&#8221;"> 
	<!ENTITY pound  "&#163;">
	<!ENTITY yen    "&#165;">
	<!ENTITY euro   "&#8364;">
]>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="utf-8" doctype-public="-//W3C//DTD XHTML 1.0 Transitional//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"/>
<xsl:template match="/">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>Elektromania Scene Release listing</title>
<style type="text/css">
<xsl:comment>
body {
	font-family: Verdana, Arial, Helvetica, sans-serif;
	font-size: 12px;
}
</xsl:comment>
</style>
<link href="file:///C|/PlayListGen/xmlstyle.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<xsl:comment>
</xsl:comment>
</style>
</head>

<body>
<p><strong>Scene releases in the game:</strong></p>
<p>
  <xsl:for-each select="MusicSceneDB/SceneRelease">
    <xsl:sort select="Name"/>
    <div class="reltitle"><xsl:value-of select="Name"/>  [<xsl:value-of select="format-number(Totalsize div 1000000, '###')"/>mb]</div>
  <div id="filelist">
      <br />   <table width="816" border="0" cellpadding="4" cellspacing="0">
 <tr>
    <td bgcolor="#0099FF"><strong>File name</strong></td>
    <td bgcolor="#0099FF"><strong>File size</strong></td>
    <td bgcolor="#0099FF"><strong>Content type</strong></td>
  </tr>
    <xsl:for-each select="FileSystem/FSFile">
    
  <tr>
    <td><xsl:value-of select="Name"/></td>
    <td><xsl:value-of select="format-number(@size,'#,###;(#,###)')"/> bytes</td>
    <td><xsl:value-of select="@content-type"/></td>
  </tr>
    </xsl:for-each>
 </table>
   
    <br /> </div>
  </xsl:for-each>
</p>

<p>&nbsp; </p>
</body>
</html>

</xsl:template>
</xsl:stylesheet>