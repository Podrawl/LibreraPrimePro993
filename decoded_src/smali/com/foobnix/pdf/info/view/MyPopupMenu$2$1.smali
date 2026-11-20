.class Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;
.super Ljava/lang/Object;
.source "MyPopupMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MyPopupMenu$2;->populateView(Landroid/view/View;ILcom/foobnix/pdf/info/view/MyPopupMenu$Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/MyPopupMenu$2;

.field final synthetic val$item:Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

.field final synthetic val$stringRes:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MyPopupMenu$2;Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 162
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->this$1:Lcom/foobnix/pdf/info/view/MyPopupMenu$2;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->val$item:Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->val$stringRes:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 166
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->val$item:Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->click:Landroid/view/MenuItem$OnMenuItemClickListener;

    if-eqz p1, :cond_0

    .line 167
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->val$item:Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->click:Landroid/view/MenuItem$OnMenuItemClickListener;

    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu$MyMenuItem;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->val$stringRes:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$MyMenuItem;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem$OnMenuItemClickListener;->onMenuItemClick(Landroid/view/MenuItem;)Z

    .line 170
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;->this$1:Lcom/foobnix/pdf/info/view/MyPopupMenu$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;->val$p1:Landroid/widget/ListPopupWindow;

    invoke-virtual {p1}, Landroid/widget/ListPopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 172
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
