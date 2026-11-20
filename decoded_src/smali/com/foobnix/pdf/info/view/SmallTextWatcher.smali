.class public abstract Lcom/foobnix/pdf/info/view/SmallTextWatcher;
.super Ljava/lang/Object;
.source "SmallTextWatcher.java"

# interfaces
.implements Landroid/text/TextWatcher;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/SmallTextWatcher;->onTextChanged(Ljava/lang/String;)V

    return-void
.end method

.method public abstract onTextChanged(Ljava/lang/String;)V
.end method
