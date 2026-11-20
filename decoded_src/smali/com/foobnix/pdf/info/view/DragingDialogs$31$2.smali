.class Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$31;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

.field final synthetic val$contentList:Landroid/widget/ListView;


# direct methods
.method public static synthetic $r8$lambda$BhIesBvzcqnSDiFgdZvGAN0Lm_E(Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;Ljava/util/List;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->lambda$run$0(Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31;Landroid/widget/ListView;)V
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

    .line 3055
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->val$contentList:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;Ljava/util/List;)Z
    .locals 6

    .line 3058
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;Ljava/util/List;Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;)V

    invoke-virtual {v3, v0}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3057
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->val$contentList:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$onClickContent:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v4, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V

    return-void
.end method
