.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$i:F

.field final synthetic val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Lcom/foobnix/pdf/info/view/CustomSeek;F)V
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

    .line 1013
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;->val$i:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 1015
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;->val$i:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 1016
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->sendProgressChanged()V

    const/4 p1, 0x0

    return p1
.end method
