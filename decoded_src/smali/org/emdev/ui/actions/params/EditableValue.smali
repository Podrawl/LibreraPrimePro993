.class public Lorg/emdev/ui/actions/params/EditableValue;
.super Lorg/emdev/ui/actions/params/AbstractActionParameter;
.source "EditableValue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;
    }
.end annotation


# instance fields
.field private final input:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/widget/EditText;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lorg/emdev/ui/actions/params/AbstractActionParameter;-><init>(Ljava/lang/String;)V

    .line 14
    iput-object p2, p0, Lorg/emdev/ui/actions/params/EditableValue;->input:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/Object;
    .locals 2

    .line 19
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getInputType()I

    move-result v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    .line 20
    new-instance v0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;

    iget-object v1, p0, Lorg/emdev/ui/actions/params/EditableValue;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;-><init>(Landroid/text/Editable;)V

    return-object v0

    .line 22
    :cond_0
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    return-object v0
.end method
