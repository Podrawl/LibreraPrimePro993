.class Lcom/foobnix/ui2/fragment/PrefFragment2$65$2;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$65;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$65;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2023
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65$2;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 2027
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isStarsInWidget:Z

    .line 2028
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65$2;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    .line 2029
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isStarsInWidget:Z

    if-eqz v0, :cond_0

    .line 2030
    sget v0, Lcom/foobnix/pdf/info/R$string;->starred:I

    goto :goto_0

    .line 2031
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$string;->recent:I

    .line 2028
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 2032
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65$2;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 2034
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    const/4 p1, 0x0

    return p1
.end method
