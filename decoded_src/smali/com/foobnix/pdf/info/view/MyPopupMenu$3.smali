.class Lcom/foobnix/pdf/info/view/MyPopupMenu$3;
.super Ljava/lang/Object;
.source "MyPopupMenu.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MyPopupMenu;->show(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

.field final synthetic val$p1:Landroid/widget/ListPopupWindow;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/widget/ListPopupWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->val$p1:Landroid/widget/ListPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->val$p1:Landroid/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroid/widget/ListPopupWindow;->dismiss()V

    .line 206
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->-$$Nest$fgetisTabsActivity(Lcom/foobnix/pdf/info/view/MyPopupMenu;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 207
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMainMode:I

    if-ne v0, v1, :cond_1

    .line 208
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    goto :goto_0

    .line 211
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    if-ne v0, v1, :cond_1

    .line 212
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 215
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->-$$Nest$fgetonDismissListener(Lcom/foobnix/pdf/info/view/MyPopupMenu;)Landroid/widget/PopupWindow$OnDismissListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 216
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->-$$Nest$fgetonDismissListener(Lcom/foobnix/pdf/info/view/MyPopupMenu;)Landroid/widget/PopupWindow$OnDismissListener;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_2
    return-void
.end method
