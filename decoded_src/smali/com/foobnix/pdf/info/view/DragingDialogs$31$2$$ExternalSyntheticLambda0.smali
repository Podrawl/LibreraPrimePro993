.class public final synthetic Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;

.field public final synthetic f$1:Landroid/widget/ListView;

.field public final synthetic f$2:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field public final synthetic f$3:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ListView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$2:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$3:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

    return-void
.end method


# virtual methods
.method public final onResultRecive(Ljava/lang/Object;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$2:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;->f$3:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->$r8$lambda$BhIesBvzcqnSDiFgdZvGAN0Lm_E(Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;Ljava/util/List;)Z

    move-result p1

    return p1
.end method
