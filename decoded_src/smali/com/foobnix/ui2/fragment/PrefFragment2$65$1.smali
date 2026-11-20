.class Lcom/foobnix/ui2/fragment/PrefFragment2$65$1;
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

    .line 2004
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 2008
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isStarsInWidget:Z

    .line 2009
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    .line 2010
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isStarsInWidget:Z

    if-eqz v1, :cond_0

    .line 2011
    sget v1, Lcom/foobnix/pdf/info/R$string;->starred:I

    goto :goto_0

    .line 2012
    :cond_0
    sget v1, Lcom/foobnix/pdf/info/R$string;->recent:I

    .line 2009
    :goto_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 2013
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$65;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 2015
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    return v0
.end method
