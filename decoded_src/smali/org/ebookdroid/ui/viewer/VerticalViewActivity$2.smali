.class Lorg/ebookdroid/ui/viewer/VerticalViewActivity$2;
.super Ljava/lang/Object;
.source "VerticalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->onResume()V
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

    .line 213
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$2;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$2;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->view:Lorg/ebookdroid/ui/viewer/IView;

    if-eqz v0, :cond_0

    .line 217
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$2;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->view:Lorg/ebookdroid/ui/viewer/IView;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->redrawView()V

    :cond_0
    return-void
.end method
