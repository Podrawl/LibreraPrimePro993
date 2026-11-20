.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;Ljava/lang/String;I)V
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

    .line 316
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;->val$filePath:Ljava/lang/String;

    iput p3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 320
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->res:Ljava/util/List;

    new-instance v1, Landroidx/core/util/Pair;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;->val$filePath:Ljava/lang/String;

    iget v3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;->val$page:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
