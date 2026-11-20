.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$1;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->show(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 85
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    return-void
.end method
