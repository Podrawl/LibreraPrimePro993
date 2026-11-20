.class public abstract Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;
.super Ljava/lang/Object;
.source "LWXMLElementDelegationTranslator.java"

# interfaces
.implements Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<I:",
        "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
        "O:",
        "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
        "C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
        "TI;TO;TC;>;"
    }
.end annotation


# instance fields
.field private final elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
            "TI;TO;TC;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
            "TI;TO;TC;>;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    return-void
.end method


# virtual methods
.method public translateAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLElementDelegationTranslator;->elementTranslator:Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    invoke-interface {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method
