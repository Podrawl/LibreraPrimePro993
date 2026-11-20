.class public Lmobi/librera/smartreflow/model/Word;
.super Lmobi/librera/smartreflow/model/Rect;
.source "Word.java"


# instance fields
.field public isFirstWord:Z

.field public isLastWord:Z

.field public offsetLeft:I

.field public offsetTop:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lmobi/librera/smartreflow/model/Rect;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2}, Lmobi/librera/smartreflow/model/Rect;-><init>(II)V

    return-void
.end method
