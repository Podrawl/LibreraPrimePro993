.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$37;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onEvent(Lcom/foobnix/pdf/search/activity/msg/MessageEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1643
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$37;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1647
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$37;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->closeApp(Landroid/content/Context;)V

    return-void
.end method
