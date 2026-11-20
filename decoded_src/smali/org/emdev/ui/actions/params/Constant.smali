.class public Lorg/emdev/ui/actions/params/Constant;
.super Lorg/emdev/ui/actions/params/AbstractActionParameter;
.source "Constant.java"


# instance fields
.field private m_value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lorg/emdev/ui/actions/params/AbstractActionParameter;-><init>(Ljava/lang/String;)V

    .line 19
    iput-object p2, p0, Lorg/emdev/ui/actions/params/Constant;->m_value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 29
    iget-object v0, p0, Lorg/emdev/ui/actions/params/Constant;->m_value:Ljava/lang/Object;

    return-object v0
.end method
