<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="utf-8" indent="yes"/>

    <!-- Группировка по городам -->
    <xsl:key name="cityKey" match="item" use="@city"/>

    <!-- Группировка по компаниям внутри города -->
    <xsl:key name="orgKey" match="item"
             use="concat(@city,'|',@org)"/>

    <xsl:template match="/orgs">
        <html>
            <head>
                <meta charset="utf-8"/>
                <title>Города</title>
            </head>
            <body>

                <h1>Города и компании</h1>

                <ul>

                    <!-- Уникальные города -->
                    <xsl:for-each select="
                        item[
                            generate-id() =
                            generate-id(
                                key('cityKey', @city)[1]
                            )
                        ]">

                        <xsl:sort select="@city"/>

                        <li>

                            <h3>
                                <xsl:value-of select="@city"/>
                            </h3>

                            <p>
                                Всего товаров:
                                <xsl:value-of
                                    select="count(key('cityKey', @city))"/>
                            </p>

                            <!-- Уникальные компании в данном городе -->
                            <xsl:for-each select="
                                key('cityKey', @city)
                                [
                                    generate-id() =
                                    generate-id(
                                        key(
                                            'orgKey',
                                            concat(@city,'|',@org)
                                        )[1]
                                    )
                                ]">

                                <ul>
                                    <li>

                                        <h4>
                                            <xsl:value-of select="@org"/>
                                        </h4>

                                        <p>
                                            Всего товаров:
                                            <xsl:value-of
                                                select="
                                                    count(
                                                        key(
                                                            'orgKey',
                                                            concat(@city,'|',@org)
                                                        )
                                                    )"/>
                                        </p>

                                        <ul>

                                            <xsl:for-each select="
                                                key(
                                                    'orgKey',
                                                    concat(@city,'|',@org)
                                                )">

                                                <xsl:sort select="@title"/>

                                                <li>
                                                    <xsl:value-of select="@title"/>
                                                </li>

                                            </xsl:for-each>

                                        </ul>

                                    </li>
                                </ul>

                            </xsl:for-each>

                        </li>

                    </xsl:for-each>

                </ul>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>