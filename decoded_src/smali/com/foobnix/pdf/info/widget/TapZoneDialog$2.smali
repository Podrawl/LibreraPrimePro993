.class Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;
.super Ljava/lang/Object;
.source "TapZoneDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/TapZoneDialog;->show(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bottomSide:Landroid/widget/Spinner;

.field final synthetic val$leftSide:Landroid/widget/Spinner;

.field final synthetic val$rightSide:Landroid/widget/Spinner;

.field final synthetic val$topSide:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/widget/Spinner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$leftSide:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$rightSide:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$topSide:Landroid/widget/Spinner;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$bottomSide:Landroid/widget/Spinner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 61
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$leftSide:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->tapZoneLeft:I

    .line 62
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$rightSide:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->tapZoneRight:I

    .line 63
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$topSide:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->tapZoneTop:I

    .line 64
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;->val$bottomSide:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    return-void
.end method
