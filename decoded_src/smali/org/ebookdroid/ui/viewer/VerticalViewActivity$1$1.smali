.class Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1$1;
.super Ljava/lang/Object;
.source "VerticalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 171
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1$1;->this$1:Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 175
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1$1;->this$1:Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v2

    if-le v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitPosition:Ljava/lang/Boolean;

    .line 176
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1$1;->this$1:Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->orientation:I

    iput v1, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitOrientation:I

    return-void
.end method
