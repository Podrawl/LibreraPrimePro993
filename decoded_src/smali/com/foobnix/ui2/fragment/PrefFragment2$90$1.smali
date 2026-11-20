.class Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$90;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$90;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$90;Ljava/lang/String;)V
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

    .line 2572
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$90;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 2576
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$90;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$90;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$90;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/PrefFragment2$90;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    .line 2577
    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->convert_to:I

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/foobnix/model/AppState;->CONVERTERS:Ljava/util/Map;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$90$1;->val$id:Ljava/lang/String;

    .line 2579
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 2576
    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/ShareDialog;->showsItemsDialog(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
