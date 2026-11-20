.class public interface abstract Lat/stefl/commons/lwxml/translator/LWXMLTranslator;
.super Ljava/lang/Object;
.source "LWXMLTranslator.java"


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
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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
.end method
