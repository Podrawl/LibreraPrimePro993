.class Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$7;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 555
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 557
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppSP;->isCropSymetry:Z

    if-eqz p2, :cond_0

    .line 559
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->getCurrentValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 560
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;->val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->getCurrentValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    :cond_0
    return-void
.end method
