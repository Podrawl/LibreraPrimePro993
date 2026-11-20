.class Lcom/foobnix/pdf/info/view/BookmarkPanel$2;
.super Ljava/lang/Object;
.source "BookmarkPanel.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

.field final synthetic val$musicButtonPanel:Landroid/view/View;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$pagesBookmark:Landroid/widget/ImageView;

.field final synthetic val$pageshelper:Landroid/widget/LinearLayout;

.field final synthetic val$quickBookmark:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/model/AppBookmark;Ljava/lang/Runnable;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$appBookmark:Lcom/foobnix/model/AppBookmark;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$pageshelper:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$musicButtonPanel:Landroid/view/View;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$pagesBookmark:Landroid/widget/ImageView;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$quickBookmark:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 113
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->delete_this_bookmark_:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;-><init>(Lcom/foobnix/pdf/info/view/BookmarkPanel$2;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1
.end method
