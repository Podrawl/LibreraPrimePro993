.class Lorg/ebookdroid/droids/MobiContext$1;
.super Ljava/lang/Thread;
.source "MobiContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/droids/MobiContext;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/droids/MobiContext;

.field final synthetic val$jsonFile:Ljava/io/File;

.field final synthetic val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;


# direct methods
.method constructor <init>(Lorg/ebookdroid/droids/MobiContext;Ljava/lang/String;Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 70
    iput-object p1, p0, Lorg/ebookdroid/droids/MobiContext$1;->this$0:Lorg/ebookdroid/droids/MobiContext;

    iput-object p3, p0, Lorg/ebookdroid/droids/MobiContext$1;->val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iput-object p4, p0, Lorg/ebookdroid/droids/MobiContext$1;->val$jsonFile:Ljava/io/File;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 75
    :try_start_0
    invoke-static {}, Lcom/foobnix/ext/EpubExtractor;->get()Lcom/foobnix/ext/EpubExtractor;

    move-result-object v1

    iget-object v2, p0, Lorg/ebookdroid/droids/MobiContext$1;->this$0:Lorg/ebookdroid/droids/MobiContext;

    iget-object v2, v2, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EpubExtractor;->getFooterNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 76
    const-string v2, "new file name"

    iget-object v3, p0, Lorg/ebookdroid/droids/MobiContext$1;->this$0:Lorg/ebookdroid/droids/MobiContext;

    iget-object v3, v3, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 77
    iget-object v2, p0, Lorg/ebookdroid/droids/MobiContext$1;->val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-virtual {v2, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    .line 79
    iget-object v2, p0, Lorg/ebookdroid/droids/MobiContext$1;->val$jsonFile:Ljava/io/File;

    invoke-static {v2, v1}, Lcom/foobnix/pdf/info/JsonHelper;->mapToFile(Ljava/io/File;Ljava/util/Map;)V

    .line 80
    const-string v1, "save notes to file"

    iget-object v2, p0, Lorg/ebookdroid/droids/MobiContext$1;->val$jsonFile:Ljava/io/File;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 82
    iget-object v1, p0, Lorg/ebookdroid/droids/MobiContext$1;->this$0:Lorg/ebookdroid/droids/MobiContext;

    invoke-virtual {v1}, Lorg/ebookdroid/droids/MobiContext;->removeTempFilesIfCancel()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 90
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 85
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 87
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
