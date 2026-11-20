.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$1;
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


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 286
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->-$$Nest$sfgetinfoView1()Landroid/widget/TextView;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->searching_please_wait_:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method
