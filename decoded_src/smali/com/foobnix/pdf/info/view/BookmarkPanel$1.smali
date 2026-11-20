.class Lcom/foobnix/pdf/info/view/BookmarkPanel$1;
.super Ljava/lang/Object;
.source "BookmarkPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/BookmarkPanel;->showPagesHelper(Landroid/widget/LinearLayout;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appBookmark:Lcom/foobnix/model/AppBookmark;

.field final synthetic val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$appBookmark:Lcom/foobnix/model/AppBookmark;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput p3, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$num:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 100
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$appBookmark:Lcom/foobnix/model/AppBookmark;

    iget-boolean p1, p1, Lcom/foobnix/model/AppBookmark;->isF:Z

    if-eqz p1, :cond_0

    .line 101
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$appBookmark:Lcom/foobnix/model/AppBookmark;

    iput-object v0, p1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->floatingBookmark:Lcom/foobnix/model/AppBookmark;

    goto :goto_0

    .line 103
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->floatingBookmark:Lcom/foobnix/model/AppBookmark;

    .line 106
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;->val$num:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    return-void
.end method
