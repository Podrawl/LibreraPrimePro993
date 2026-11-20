.class Lcom/foobnix/test/ActivityB$1;
.super Ljava/lang/Object;
.source "ActivityB.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/test/ActivityB;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/test/ActivityB;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/test/ActivityB;Landroid/widget/TextView;Landroid/os/Handler;)V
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

    .line 26
    iput-object p1, p0, Lcom/foobnix/test/ActivityB$1;->this$0:Lcom/foobnix/test/ActivityB;

    iput-object p2, p0, Lcom/foobnix/test/ActivityB$1;->val$textView:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/test/ActivityB$1;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 29
    iget-object v0, p0, Lcom/foobnix/test/ActivityB$1;->this$0:Lcom/foobnix/test/ActivityB;

    iget v1, v0, Lcom/foobnix/test/ActivityB;->counter:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/foobnix/test/ActivityB;->counter:I

    .line 30
    iget-object v0, p0, Lcom/foobnix/test/ActivityB$1;->val$textView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Activity B:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/test/ActivityB$1;->this$0:Lcom/foobnix/test/ActivityB;

    iget v2, v2, Lcom/foobnix/test/ActivityB;->counter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    iget-object v0, p0, Lcom/foobnix/test/ActivityB$1;->val$h:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
