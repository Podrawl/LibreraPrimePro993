.class public Lmobi/librera/smartreflow/model/Rect;
.super Ljava/lang/Object;
.source "Rect.java"


# instance fields
.field public x1:I

.field public x2:I

.field public y1:I

.field public y2:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    .line 15
    iput p2, p0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    .line 20
    iput p2, p0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    .line 21
    iput p3, p0, Lmobi/librera/smartreflow/model/Rect;->x2:I

    .line 22
    iput p4, p0, Lmobi/librera/smartreflow/model/Rect;->y2:I

    return-void
.end method


# virtual methods
.method public height()I
    .locals 2

    .line 30
    iget v0, p0, Lmobi/librera/smartreflow/model/Rect;->y2:I

    iget v1, p0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public width()I
    .locals 2

    .line 26
    iget v0, p0, Lmobi/librera/smartreflow/model/Rect;->x2:I

    iget v1, p0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    sub-int/2addr v0, v1

    return v0
.end method
