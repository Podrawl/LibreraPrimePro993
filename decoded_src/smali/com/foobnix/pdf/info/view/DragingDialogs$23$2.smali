.class Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$23;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemAdapter;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23;Lcom/foobnix/android/utils/BaseItemAdapter;)V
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

    .line 2623
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->val$adapter:Lcom/foobnix/android/utils/BaseItemAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 2625
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget p4, Lcom/foobnix/model/AppState;->EDIT_PEN:I

    iput p4, p1, Lcom/foobnix/model/AppState;->editWith:I

    .line 2626
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p4

    iget-object p4, p4, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    invoke-virtual {p1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 p4, 0x8

    if-eqz p1, :cond_0

    .line 2627
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string p2, ""

    iput-object p2, p1, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2628
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-virtual {p1, p4}, Lcom/foobnix/pdf/info/view/DrawView;->setVisibility(I)V

    goto :goto_0

    .line 2630
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2631
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->editAlphaColor:I

    .line 2632
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2631
    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/IMG;->alphaColor(ILjava/lang/String;)I

    move-result p1

    .line 2633
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object p2, p2, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p5

    iget p5, p5, Lcom/foobnix/model/AppState;->editLineWidth:F

    invoke-virtual {p2, p1, p5}, Lcom/foobnix/pdf/info/view/DrawView;->setColor(IF)V

    .line 2634
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/DrawView;->setVisibility(I)V

    if-nez p3, :cond_1

    .line 2636
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-virtual {p1, p4}, Lcom/foobnix/pdf/info/view/DrawView;->setVisibility(I)V

    .line 2637
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget p2, Lcom/foobnix/model/AppState;->EDIT_DELETE:I

    iput p2, p1, Lcom/foobnix/model/AppState;->editWith:I

    .line 2640
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;->val$adapter:Lcom/foobnix/android/utils/BaseItemAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemAdapter;->notifyDataSetChanged()V

    return-void
.end method
