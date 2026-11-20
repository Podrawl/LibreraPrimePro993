.class Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs$43$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Dialogs$43$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1159
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;->this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1163
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;->this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$checked:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1165
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;->this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->val$tagName:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/model/Tags2;->deleteTag(Ljava/lang/String;)V

    .line 1167
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;->this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$allTags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1168
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;->this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$allTags:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/Tags2;->getAllTags()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1170
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;->this$1:Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/Dialogs$43;->notifyDataSetChanged()V

    return-void
.end method
