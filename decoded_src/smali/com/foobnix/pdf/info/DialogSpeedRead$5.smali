.class Lcom/foobnix/pdf/info/DialogSpeedRead$5;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$i:I

.field final synthetic val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$5;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$5;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 125
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$5;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$5;->val$i:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 126
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$5;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->sendProgressChanged()V

    const/4 p1, 0x0

    return p1
.end method
