.class Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;
.super Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.source "WmfRectRegion.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiRegion;


# instance fields
.field private bottom:I

.field private left:I

.field private right:I

.field private top:I


# direct methods
.method public constructor <init>(IIIII)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;-><init>(I)V

    .line 13
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->left:I

    .line 14
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->top:I

    .line 15
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->right:I

    .line 16
    iput p5, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->bottom:I

    return-void
.end method


# virtual methods
.method public getBottom()I
    .locals 1

    .line 32
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->bottom:I

    return v0
.end method

.method public getLeft()I
    .locals 1

    .line 20
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->left:I

    return v0
.end method

.method public getRight()I
    .locals 1

    .line 28
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->right:I

    return v0
.end method

.method public getTop()I
    .locals 1

    .line 24
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfRectRegion;->top:I

    return v0
.end method
