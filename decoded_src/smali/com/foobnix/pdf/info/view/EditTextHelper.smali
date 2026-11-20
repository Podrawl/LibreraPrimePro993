.class public Lcom/foobnix/pdf/info/view/EditTextHelper;
.super Ljava/lang/Object;
.source "EditTextHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enableKeyboardSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x6

    .line 14
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 15
    new-instance v0, Lcom/foobnix/pdf/info/view/EditTextHelper$1;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/EditTextHelper$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 25
    new-instance v0, Lcom/foobnix/pdf/info/view/EditTextHelper$2;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/EditTextHelper$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method
