.class Lcom/foobnix/pdf/info/DialogSpeedRead$7;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onNext:Landroid/widget/ImageView;

.field final synthetic val$onPrev:Landroid/widget/ImageView;

.field final synthetic val$onReset:Landroid/widget/TextView;

.field final synthetic val$task:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/Runnable;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 258
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onReset:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$task:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onNext:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onPrev:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 262
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onReset:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 263
    sget-object p1, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    sget-object v1, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 264
    sget-object p1, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 265
    new-instance p1, Ljava/lang/Thread;

    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$task:Ljava/lang/Runnable;

    const-string v1, "@T isActiveSpeedRead"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 267
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onNext:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 268
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onPrev:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 270
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onNext:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 271
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$7;->val$onPrev:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
