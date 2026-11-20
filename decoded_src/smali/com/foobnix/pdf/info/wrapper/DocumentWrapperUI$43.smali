.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->doChooseNextType(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

.field final synthetic val$n:I

.field final synthetic val$values:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;Ljava/util/List;I)V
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

    .line 1538
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->val$values:Ljava/util/List;

    iput p3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 1542
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->val$values:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->val$n:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->nextScreenScrollBy:I

    .line 1543
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initNextType()V

    .line 1544
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$43;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    const/4 p1, 0x0

    return p1
.end method
