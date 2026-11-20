.class Lcom/foobnix/ui2/fragment/SearchFragment2$27;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->popupMenu(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

.field final synthetic val$actions:Ljava/util/List;

.field final synthetic val$icons:Ljava/util/List;

.field final synthetic val$index:I

.field final synthetic val$names:Ljava/util/List;

.field final synthetic val$onGridList:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 1094
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$actions:Ljava/util/List;

    iput p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$index:I

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$onGridList:Landroid/widget/ImageView;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$icons:Ljava/util/List;

    iput-object p6, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$names:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 6

    .line 1097
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$actions:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    .line 1098
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$onGridList:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$icons:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1099
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$onGridList:Landroid/widget/ImageView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->cd_view_menu:I

    .line 1100
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$names:Ljava/util/List;

    iget v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->val$index:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1099
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 p1, 0x8

    .line 1102
    new-array v0, p1, [Ljava/lang/Integer;

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v0, v4

    const/4 v3, 0x6

    .line 1103
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v0, v5

    const/4 v4, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v4

    const/16 p1, 0x9

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    const/16 p1, 0xa

    .line 1104
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x7

    aput-object p1, v0, v1

    .line 1102
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 1105
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->libraryMode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1106
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1109
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridList()V

    .line 1110
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    return v2
.end method
