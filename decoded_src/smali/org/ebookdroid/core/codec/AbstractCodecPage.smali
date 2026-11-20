.class public abstract Lorg/ebookdroid/core/codec/AbstractCodecPage;
.super Ljava/lang/Object;
.source "AbstractCodecPage.java"

# interfaces
.implements Lorg/ebookdroid/core/codec/CodecPage;


# instance fields
.field path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAnnotations()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation

    .line 41
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/info/Prefs;->isErrorExist(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 45
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/info/Prefs;->put(Ljava/lang/String;I)V

    .line 46
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/AbstractCodecPage;->getAnnotationsImpl()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v1

    iget-object v3, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v1

    iget-object v3, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 49
    throw v0
.end method

.method public getPageLinks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 22
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 4

    .line 28
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/info/Prefs;->isErrorExist(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 29
    new-array v0, v0, [I

    const/4 v1, 0x1

    aput v2, v0, v1

    aput v2, v0, v2

    const-class v1, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    return-object v0

    .line 32
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/info/Prefs;->put(Ljava/lang/String;I)V

    .line 33
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/AbstractCodecPage;->getTextImpl()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v1

    iget-object v3, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v1

    iget-object v3, p0, Lorg/ebookdroid/core/codec/AbstractCodecPage;->path:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 36
    throw v0
.end method

.method public abstract getTextImpl()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
.end method
