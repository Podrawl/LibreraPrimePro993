.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2;->popupMenu(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

.field final synthetic val$actions:Ljava/util/List;

.field final synthetic val$icons:Ljava/util/List;

.field final synthetic val$index:I

.field final synthetic val$onGridList:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$actions:Ljava/util/List;

    iput p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$index:I

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$onGridList:Landroid/widget/ImageView;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$icons:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 150
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$actions:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->bookmarksMode:I

    .line 151
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$onGridList:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$icons:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->val$index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 152
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksSearchContainer:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 154
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    const/4 p1, 0x0

    return p1
.end method
