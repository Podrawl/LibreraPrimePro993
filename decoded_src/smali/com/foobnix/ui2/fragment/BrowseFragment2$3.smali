.class Lcom/foobnix/ui2/fragment/BrowseFragment2$3;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 237
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByReverse:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->sortByReverse:Z

    .line 238
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetonSort(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_477_sort_attributes_alt:I

    goto :goto_0

    .line 239
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_476_sort_attributes:I

    .line 238
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 240
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetsortOrder(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    goto :goto_1

    .line 241
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    .line 240
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 243
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->populate()V

    return-void
.end method
