.class Lorg/ebookdroid/ui/viewer/ViewerActivityController$4;
.super Ljava/lang/Object;
.source "ViewerActivityController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/ViewerActivityController;->doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$4;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 387
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$4;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->redrawView()V

    return-void
.end method
