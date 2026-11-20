.class Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$14;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$searchEdit:Landroid/widget/EditText;

.field final synthetic val$searchingMsg:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/widget/EditText;Landroid/widget/TextView;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1422
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$searchEdit:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$searchingMsg:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1424
    sget-boolean p1, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    const/4 v0, 0x0

    .line 1425
    sput-boolean v0, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    if-nez p1, :cond_0

    .line 1427
    const-string p1, ""

    sput-object p1, Lcom/foobnix/pdf/info/view/DragingDialogs;->lastSearchText:Ljava/lang/String;

    .line 1428
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$searchEdit:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1429
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    .line 1430
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$searchingMsg:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1431
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1432
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
