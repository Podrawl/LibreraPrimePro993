.class Lcom/foobnix/sys/VerticalModeController$5;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V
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
        "Lorg/ebookdroid/core/codec/Annotation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;

.field final synthetic val$page:Lorg/ebookdroid/core/Page;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;Lorg/ebookdroid/core/Page;)V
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

    .line 457
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$5;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$5;->val$page:Lorg/ebookdroid/core/Page;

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

    .line 457
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/foobnix/sys/VerticalModeController$5;->onResultRecive(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;)Z"
        }
    .end annotation

    .line 461
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$5;->val$page:Lorg/ebookdroid/core/Page;

    iput-object p1, v0, Lorg/ebookdroid/core/Page;->annotations:Ljava/util/List;

    .line 462
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$5;->val$page:Lorg/ebookdroid/core/Page;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p1, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    .line 463
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$5;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {p1}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->toggleRenderingEffects()V

    const/4 p1, 0x0

    return p1
.end method
