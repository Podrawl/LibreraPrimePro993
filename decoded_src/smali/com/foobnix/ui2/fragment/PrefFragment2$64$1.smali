.class Lcom/foobnix/ui2/fragment/PrefFragment2$64$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$64;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$64;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$64;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1953
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$64$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$64;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 1957
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->WIDGET_LIST:I

    iput v0, p1, Lcom/foobnix/model/AppState;->widgetType:I

    .line 1959
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$64$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$64;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$64;->val$widgetLayout:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->list:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 1960
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$64$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$64;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$64;->val$widgetLayout:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1961
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    const/4 p1, 0x0

    return p1
.end method
