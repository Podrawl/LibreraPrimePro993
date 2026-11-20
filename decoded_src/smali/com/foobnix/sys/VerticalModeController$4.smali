.class Lcom/foobnix/sys/VerticalModeController$4;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->saveChanges(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Landroid/util/Pair<",
        "Ljava/lang/Integer;",
        "Ljava/util/List<",
        "Lorg/ebookdroid/core/codec/Annotation;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 380
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$4;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Landroid/util/Pair;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;)Z"
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$4;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iput-object p1, v0, Lorg/ebookdroid/core/Page;->annotations:Ljava/util/List;

    .line 385
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$4;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {p1}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->toggleRenderingEffects()V

    const/4 p1, 0x0

    return p1
.end method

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

    .line 380
    check-cast p1, Landroid/util/Pair;

    invoke-virtual {p0, p1}, Lcom/foobnix/sys/VerticalModeController$4;->onResultRecive(Landroid/util/Pair;)Z

    move-result p1

    return p1
.end method
