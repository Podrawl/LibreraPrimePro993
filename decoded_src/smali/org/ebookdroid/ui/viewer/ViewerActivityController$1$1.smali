.class Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;
.super Ljava/lang/Object;
.source "ViewerActivityController.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->run()V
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
        "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;->this$1:Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;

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

    .line 213
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;->onResultRecive(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;)Z"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;->this$1:Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetwrapperControlls(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;->this$1:Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;

    iget-object v1, v1, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetcontroller(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/sys/VerticalModeController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showOutline(Ljava/util/List;I)V

    const/4 p1, 0x0

    return p1
.end method
