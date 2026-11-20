.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$9;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->getDialogView(Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 240
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    .line 241
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->-$$Nest$sfgetinfoView1()Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
