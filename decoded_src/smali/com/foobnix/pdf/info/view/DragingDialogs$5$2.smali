.class Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$5;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Landroid/widget/LinearLayout;

.field final synthetic val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/widget/LinearLayout;)V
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

    .line 320
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;->val$h:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 322
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;->val$h:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeView(Landroid/view/View;)V

    return-void
.end method
