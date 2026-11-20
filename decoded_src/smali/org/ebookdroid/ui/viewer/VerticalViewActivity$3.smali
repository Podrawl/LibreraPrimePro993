.class Lorg/ebookdroid/ui/viewer/VerticalViewActivity$3;
.super Ljava/lang/Object;
.source "VerticalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/ui/viewer/VerticalViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 284
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$3;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    .line 288
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Close App"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 289
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$3;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivityFinal(Ljava/lang/Runnable;)V

    .line 290
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$3;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->closeApp(Landroid/content/Context;)V

    return-void
.end method
