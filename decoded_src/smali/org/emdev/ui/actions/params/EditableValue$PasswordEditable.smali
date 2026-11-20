.class public Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;
.super Ljava/lang/Object;
.source "EditableValue.java"

# interfaces
.implements Landroid/text/Editable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/emdev/ui/actions/params/EditableValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PasswordEditable"
.end annotation


# instance fields
.field private final editable:Landroid/text/Editable;


# direct methods
.method constructor <init>(Landroid/text/Editable;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    return-void
.end method


# virtual methods
.method public append(C)Landroid/text/Editable;
    .locals 1

    .line 110
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->append(C)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;)Landroid/text/Editable;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 1

    .line 105
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Editable;->append(Ljava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->append(C)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1, p2, p3}, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->append(Ljava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public charAt(I)C
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->charAt(I)C

    move-result p1

    return p1
.end method

.method public clear()V
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->clear()V

    return-void
.end method

.method public clearSpans()V
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->clearSpans()V

    return-void
.end method

.method public delete(II)Landroid/text/Editable;
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public getChars(II[CI)V
    .locals 1

    .line 40
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/Editable;->getChars(II[CI)V

    return-void
.end method

.method public getFilters()[Landroid/text/InputFilter;
    .locals 1

    .line 130
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->getFilters()[Landroid/text/InputFilter;

    move-result-object v0

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSpanEnd(Ljava/lang/Object;)I
    .locals 1

    .line 145
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->getSpanEnd(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSpanFlags(Ljava/lang/Object;)I
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->getSpanFlags(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSpanStart(Ljava/lang/Object;)I
    .locals 1

    .line 140
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->getSpanStart(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Editable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public length()I
    .locals 1

    .line 55
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    return v0
.end method

.method public nextSpanTransition(IILjava/lang/Class;)I
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Editable;->nextSpanTransition(IILjava/lang/Class;)I

    move-result p1

    return p1
.end method

.method public removeSpan(Ljava/lang/Object;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->removeSpan(Ljava/lang/Object;)V

    return-void
.end method

.method public replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 6

    .line 50
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 1

    .line 125
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1}, Landroid/text/Editable;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/emdev/ui/actions/params/EditableValue$PasswordEditable;->editable:Landroid/text/Editable;

    invoke-interface {v0, p1, p2}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 90
    const-string v0, "*******"

    return-object v0
.end method
