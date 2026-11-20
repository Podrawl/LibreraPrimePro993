.class public Lcom/foobnix/pdf/info/view/confline/ConfAction;
.super Ljava/lang/Object;
.source "ConfAction.java"


# instance fields
.field public actionInt:I

.field public name:Ljava/lang/String;

.field public nameResId:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->name:Ljava/lang/String;

    .line 20
    iput p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->nameResId:I

    .line 21
    iput p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->actionInt:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->name:Ljava/lang/String;

    .line 14
    iput p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->actionInt:I

    const/4 p1, 0x0

    .line 15
    iput p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->nameResId:I

    return-void
.end method

.method public static of(II)Lcom/foobnix/pdf/info/view/confline/ConfAction;
    .locals 1

    .line 33
    new-instance v0, Lcom/foobnix/pdf/info/view/confline/ConfAction;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/view/confline/ConfAction;-><init>(II)V

    return-object v0
.end method

.method public static of(Ljava/lang/String;I)Lcom/foobnix/pdf/info/view/confline/ConfAction;
    .locals 1

    .line 37
    new-instance v0, Lcom/foobnix/pdf/info/view/confline/ConfAction;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/view/confline/ConfAction;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method


# virtual methods
.method public setTextTo(Landroid/widget/TextView;)V
    .locals 1

    .line 25
    iget v0, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->nameResId:I

    if-eqz v0, :cond_0

    .line 26
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/confline/ConfAction;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
