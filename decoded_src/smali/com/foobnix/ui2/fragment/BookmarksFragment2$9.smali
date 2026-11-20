.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 270
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 274
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksSearchContainer:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 276
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksSearchContainer:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 277
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    goto :goto_0

    .line 279
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksSearchContainer:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 281
    :goto_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 282
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method
