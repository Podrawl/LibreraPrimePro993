.class public abstract Lorg/emdev/ui/actions/params/AbstractActionParameter;
.super Ljava/lang/Object;
.source "AbstractActionParameter.java"

# interfaces
.implements Lorg/emdev/ui/actions/IActionParameter;


# instance fields
.field private m_name:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lorg/emdev/ui/actions/params/AbstractActionParameter;->m_name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lorg/emdev/ui/actions/params/AbstractActionParameter;->m_name:Ljava/lang/String;

    return-object v0
.end method
