.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$colorName:Ljava/lang/String;

.field final synthetic val$selection:Landroid/widget/ImageView;

.field final synthetic val$strike:Landroid/widget/ImageView;

.field final synthetic val$underLine:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/lang/String;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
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

    .line 1777
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$colorName:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$underLine:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$strike:Landroid/widget/ImageView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$selection:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1781
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$colorName:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    .line 1782
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$underLine:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$colorName:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1783
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$strike:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$colorName:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1784
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$selection:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;->val$colorName:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    return-void
.end method
