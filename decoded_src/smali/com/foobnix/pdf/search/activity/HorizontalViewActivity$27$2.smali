.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$2;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 855
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$2;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 859
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$2;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    return-void
.end method
