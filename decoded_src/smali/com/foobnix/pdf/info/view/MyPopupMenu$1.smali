.class Lcom/foobnix/pdf/info/view/MyPopupMenu$1;
.super Ljava/lang/Object;
.source "MyPopupMenu.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MyPopupMenu;->show(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    .line 91
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$1;->val$p1:Landroid/widget/ListPopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 0

    .line 94
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$1;->val$p1:Landroid/widget/ListPopupWindow;

    invoke-virtual {p1}, Landroid/widget/ListPopupWindow;->dismiss()V

    const/4 p1, 0x1

    return p1
.end method
