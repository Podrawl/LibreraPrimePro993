.class public interface abstract Lat/stefl/opendocument/java/translator/ScriptGenerator;
.super Ljava/lang/Object;
.source "ScriptGenerator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract generateScript(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Writer;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
