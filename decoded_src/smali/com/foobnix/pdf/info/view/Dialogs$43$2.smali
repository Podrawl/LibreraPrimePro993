.class Lcom/foobnix/pdf/info/view/Dialogs$43$2;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs$43;->populateView(Landroid/view/View;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

.field final synthetic val$tagName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Dialogs$43;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1155
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->val$tagName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1159
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$a:Landroid/app/Activity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->do_you_want_to_delete_this_tag_from_all_books_:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/Dialogs$43$2$1;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$43$2;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
