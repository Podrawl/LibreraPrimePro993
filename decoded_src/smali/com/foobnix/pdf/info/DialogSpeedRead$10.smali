.class Lcom/foobnix/pdf/info/DialogSpeedRead$10;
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
.field final synthetic val$textWord:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 301
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$10;->val$textWord:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 305
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$10;->val$textWord:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->start:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 306
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$10;->val$textWord:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 307
    sget-object p1, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 308
    invoke-static {v0}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfputcurrentWord(I)V

    return-void
.end method
