.class public Lat/stefl/commons/lwxml/translator/LWXMLStaticAttributeTranslator;
.super Ljava/lang/Object;
.source "LWXMLStaticAttributeTranslator.java"

# interfaces
.implements Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator<",
        "TC;>;"
    }
.end annotation


# instance fields
.field private final newAttributeName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    iput-object p1, p0, Lat/stefl/commons/lwxml/translator/LWXMLStaticAttributeTranslator;->newAttributeName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public translate(Lat/stefl/commons/lwxml/LWXMLAttribute;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/LWXMLAttribute;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    iget-object p3, p0, Lat/stefl/commons/lwxml/translator/LWXMLStaticAttributeTranslator;->newAttributeName:Ljava/lang/String;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLAttribute;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
