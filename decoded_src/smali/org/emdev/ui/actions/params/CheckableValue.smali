.class public Lorg/emdev/ui/actions/params/CheckableValue;
.super Lorg/emdev/ui/actions/params/AbstractActionParameter;
.source "CheckableValue.java"


# instance fields
.field private final input:Landroid/widget/CompoundButton;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/widget/CompoundButton;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lorg/emdev/ui/actions/params/AbstractActionParameter;-><init>(Ljava/lang/String;)V

    .line 11
    iput-object p2, p0, Lorg/emdev/ui/actions/params/CheckableValue;->input:Landroid/widget/CompoundButton;

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 16
    iget-object v0, p0, Lorg/emdev/ui/actions/params/CheckableValue;->input:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
