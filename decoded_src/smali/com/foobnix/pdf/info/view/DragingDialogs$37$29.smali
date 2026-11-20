.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$29;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$rotate:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V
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

    .line 4272
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$29;->val$rotate:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 4274
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$29;->val$rotate:Landroid/widget/TextView;

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$29$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$29$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$29;)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addRotateMenu(Landroid/view/View;Landroid/widget/PopupMenu;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;

    move-result-object p1

    .line 4279
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
