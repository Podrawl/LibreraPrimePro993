.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2169
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2171
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2174
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->rememberDictHash2:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2172
    const-string v2, "last"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2175
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2176
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-boolean v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$withAnnotation:Z

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$reloadUI:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSelectText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ZLjava/lang/Runnable;)V

    return-void
.end method
