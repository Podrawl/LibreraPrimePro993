.class Lcom/foobnix/pdf/info/DialogSpeedRead$9;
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

    .line 289
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$9;->val$textWord:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 293
    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfgetcurrentWord()I

    move-result p1

    sget-object v0, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_0

    .line 294
    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfgetcurrentWord()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfputcurrentWord(I)V

    .line 295
    iget-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$9;->val$textWord:Landroid/widget/TextView;

    sget-object v0, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfgetcurrentWord()I

    move-result v1

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
