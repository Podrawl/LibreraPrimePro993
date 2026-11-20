.class public Lcom/github/axet/lamejni/Lame;
.super Ljava/lang/Object;
.source "Lame.java"


# instance fields
.field private handle:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    sget-boolean v0, Lcom/github/axet/lamejni/Config;->natives:Z

    if-eqz v0, :cond_0

    .line 6
    const-string v0, "lame"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public native close()[B
.end method

.method public native encode([SII)[B
.end method

.method public native encode_float([FII)[B
.end method

.method public native open(IIII)V
.end method
