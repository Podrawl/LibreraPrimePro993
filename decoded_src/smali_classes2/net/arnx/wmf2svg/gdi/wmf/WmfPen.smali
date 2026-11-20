.class Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;
.super Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.source "WmfPen.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiPen;


# instance fields
.field private color:I

.field private style:I

.field private width:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 23
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;->color:I

    return v0
.end method

.method public getStyle()I
    .locals 1

    .line 15
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;->style:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 19
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;->width:I

    return v0
.end method
