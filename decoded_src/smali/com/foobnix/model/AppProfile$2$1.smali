.class Lcom/foobnix/model/AppProfile$2$1;
.super Ljava/lang/Object;
.source "AppProfile.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile$2;->populateView(Landroid/view/View;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/model/AppProfile$2;

.field final synthetic val$tagName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/model/AppProfile$2;Ljava/lang/String;)V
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

    .line 319
    iput-object p1, p0, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    iput-object p2, p0, Lcom/foobnix/model/AppProfile$2$1;->val$tagName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 322
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2;->val$a:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    iget-object v1, v1, Lcom/foobnix/model/AppProfile$2;->val$a:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->do_you_want_to_delete_:I

    .line 323
    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/model/AppProfile$2$1;->val$tagName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/model/AppProfile$2$1$1;

    invoke-direct {v1, p0}, Lcom/foobnix/model/AppProfile$2$1$1;-><init>(Lcom/foobnix/model/AppProfile$2$1;)V

    .line 322
    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
