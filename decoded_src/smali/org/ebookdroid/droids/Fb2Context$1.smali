.class Lorg/ebookdroid/droids/Fb2Context$1;
.super Ljava/lang/Thread;
.source "Fb2Context.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/droids/Fb2Context;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/droids/Fb2Context;

.field final synthetic val$fileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/ebookdroid/droids/Fb2Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lorg/ebookdroid/droids/Fb2Context$1;->this$0:Lorg/ebookdroid/droids/Fb2Context;

    iput-object p3, p0, Lorg/ebookdroid/droids/Fb2Context$1;->val$fileName:Ljava/lang/String;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 84
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/droids/Fb2Context$1;->this$0:Lorg/ebookdroid/droids/Fb2Context;

    iget-object v0, v0, Lorg/ebookdroid/droids/Fb2Context;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v1, p0, Lorg/ebookdroid/droids/Fb2Context$1;->this$0:Lorg/ebookdroid/droids/Fb2Context;

    iget-object v2, p0, Lorg/ebookdroid/droids/Fb2Context$1;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/ebookdroid/droids/Fb2Context;->getNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    .line 85
    iget-object v0, p0, Lorg/ebookdroid/droids/Fb2Context$1;->this$0:Lorg/ebookdroid/droids/Fb2Context;

    invoke-virtual {v0}, Lorg/ebookdroid/droids/Fb2Context;->removeTempFilesIfCancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    .line 87
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
