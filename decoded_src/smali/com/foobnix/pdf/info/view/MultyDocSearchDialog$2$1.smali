.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;->populateView(Landroid/view/View;ILandroidx/core/util/Pair;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$item:Landroidx/core/util/Pair;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;Ljava/io/File;Landroidx/core/util/Pair;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 132
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;->this$0:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;->val$item:Landroidx/core/util/Pair;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 136
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;->this$0:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;->val$c:Landroidx/fragment/app/FragmentActivity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;->val$file:Ljava/io/File;

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2$1;->val$item:Landroidx/core/util/Pair;

    iget-object v1, v1, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->currentPagesCount:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    return-void
.end method
