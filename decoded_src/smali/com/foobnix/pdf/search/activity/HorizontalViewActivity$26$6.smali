.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;Landroid/view/View;)V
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

    .line 802
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 806
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->val$v:Landroid/view/View;

    new-instance v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addRotateMenu(Landroid/view/View;Landroid/widget/PopupMenu;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;

    move-result-object p1

    .line 814
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    const/4 p1, 0x0

    return p1
.end method
