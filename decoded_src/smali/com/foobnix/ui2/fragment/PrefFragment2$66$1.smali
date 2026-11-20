.class Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$66;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$66;

.field final synthetic val$k:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$66;I)V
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

    .line 2059
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$66;

    iput p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;->val$k:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 2063
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;->val$k:I

    iput v0, p1, Lcom/foobnix/model/AppState;->widgetItemsCount:I

    .line 2064
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$66;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$66;->val$widgetItemsCount:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;->val$k:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2065
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$66$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$66;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$66;->val$widgetItemsCount:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 2067
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    const/4 p1, 0x0

    return p1
.end method
