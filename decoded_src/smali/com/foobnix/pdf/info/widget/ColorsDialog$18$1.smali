.class Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$18;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$18;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 498
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 502
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$18;

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$soligBG:Z

    if-eqz v0, :cond_0

    .line 503
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$18;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isColor:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void

    .line 505
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$18;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isImage:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void
.end method
