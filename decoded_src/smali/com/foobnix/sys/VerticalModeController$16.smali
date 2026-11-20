.class Lcom/foobnix/sys/VerticalModeController$16;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/util/List<",
        "Lorg/ebookdroid/core/codec/OutlineLink;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;

.field final synthetic val$resultWrapper:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 927
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$16;->val$resultWrapper:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 927
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/foobnix/sys/VerticalModeController$16;->onResultRecive(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;)Z"
        }
    .end annotation

    .line 931
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    if-nez p1, :cond_0

    .line 933
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$16;->val$resultWrapper:Lcom/foobnix/android/utils/ResultResponse;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 936
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/codec/OutlineLink;

    .line 937
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    return v3

    .line 943
    :cond_2
    :try_start_0
    iget-object v2, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v2}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v2

    invoke-virtual {v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v2

    iget-object v2, v2, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v2}, Lorg/ebookdroid/core/DecodeService;->getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_3

    return v3

    .line 946
    :cond_3
    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 947
    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "#"

    if-eqz v2, :cond_4

    :try_start_1
    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v2

    const-string v5, "#0"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 948
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iget-object v1, v1, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    new-instance v2, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getLevel()I

    move-result v6

    iget-object v0, v0, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-direct {v2, v4, v5, v6, v0}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 950
    :cond_4
    iget-wide v5, v0, Lorg/ebookdroid/core/codec/OutlineLink;->docHandle:J

    iget-object v2, v0, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-static {v5, v6, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getLinkPageWrapper(JLjava/lang/String;)I

    move-result v2

    add-int/2addr v2, v1

    .line 951
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iget-object v1, v1, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    new-instance v5, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/OutlineLink;->getLevel()I

    move-result v4

    iget-object v0, v0, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-direct {v5, v6, v2, v4, v0}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 956
    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 959
    :cond_5
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iget-object p1, p1, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/ext/CacheZipUtils;->savaJavaCache(Ljava/lang/Object;Ljava/io/File;)V

    .line 960
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$16;->val$resultWrapper:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$16;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iget-object v0, v0, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return v1
.end method
