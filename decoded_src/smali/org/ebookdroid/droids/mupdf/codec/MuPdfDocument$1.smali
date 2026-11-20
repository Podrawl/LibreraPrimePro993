.class Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;
.super Ljava/lang/Thread;
.source "MuPdfDocument.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

.field final synthetic val$info:Ljava/lang/StringBuilder;

.field final synthetic val$option:Ljava/lang/String;

.field final synthetic val$ready:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 301
    iput-object p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->this$0:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iput-object p3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$option:Ljava/lang/String;

    iput-object p4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$info:Ljava/lang/StringBuilder;

    iput-object p5, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$ready:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x1

    .line 305
    :try_start_0
    const-string v1, "getMeta"

    iget-object v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$option:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 306
    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->this$0:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-static {v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->access$000(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;)J

    move-result-wide v1

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$option:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->-$$Nest$smgetMeta(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 307
    iget-object v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$info:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    :goto_0
    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$ready:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_0
    move-exception v1

    const/4 v2, 0x0

    .line 309
    :try_start_1
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    .line 311
    iget-object v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument$1;->val$ready:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 312
    throw v1
.end method
