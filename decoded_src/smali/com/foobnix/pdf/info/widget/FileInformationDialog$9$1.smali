.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$9$1;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$9$1;->this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 324
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$9$1;->this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;->val$tagsRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 325
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 326
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
