.class Lcom/foobnix/ui2/fragment/OpdsFragment2$8;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 272
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 276
    new-instance p1, Lcom/foobnix/opds/Entry;

    invoke-direct {p1}, Lcom/foobnix/opds/Entry;-><init>()V

    .line 277
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    .line 278
    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 279
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 281
    :cond_0
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v2, v2, Lcom/foobnix/ui2/fragment/OpdsFragment2;->title:Ljava/lang/String;

    const-string v4, "assets://opds/star_1.png"

    invoke-virtual {p1, v1, v2, v0, v4}, Lcom/foobnix/opds/Entry;->setAppState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 285
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$8$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$8$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$8;)V

    invoke-static {v0, v1, p1, v3}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialog(Landroid/app/Activity;Ljava/lang/Runnable;Lcom/foobnix/opds/Entry;Z)V

    return-void

    .line 294
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    iget-object p1, p1, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, p1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    .line 295
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 296
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
