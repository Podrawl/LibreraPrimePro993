.class Lorg/ebookdroid/droids/EpubContext$1;
.super Ljava/lang/Thread;
.source "EpubContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/droids/EpubContext;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/droids/EpubContext;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;


# direct methods
.method constructor <init>(Lorg/ebookdroid/droids/EpubContext;Ljava/lang/String;Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Ljava/lang/String;)V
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

    .line 92
    iput-object p1, p0, Lorg/ebookdroid/droids/EpubContext$1;->this$0:Lorg/ebookdroid/droids/EpubContext;

    iput-object p3, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iput-object p4, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$fileName:Ljava/lang/String;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 97
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-virtual {v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getFootNotes()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v1, p0, Lorg/ebookdroid/droids/EpubContext$1;->this$0:Lorg/ebookdroid/droids/EpubContext;

    iget-object v2, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/ebookdroid/droids/EpubContext;->getNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    .line 100
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v1, p0, Lorg/ebookdroid/droids/EpubContext$1;->val$fileName:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/ext/EpubExtractor;->getAttachments(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setMediaAttachment(Ljava/util/List;)V

    .line 102
    iget-object v0, p0, Lorg/ebookdroid/droids/EpubContext$1;->this$0:Lorg/ebookdroid/droids/EpubContext;

    invoke-virtual {v0}, Lorg/ebookdroid/droids/EpubContext;->removeTempFilesIfCancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    .line 104
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
