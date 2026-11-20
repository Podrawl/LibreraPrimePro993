.class Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;
.super Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.source "WmfBrush.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiBrush;


# instance fields
.field private color:I

.field private hatch:I

.field private style:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;-><init>(I)V

    .line 12
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->style:I

    .line 13
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->color:I

    .line 14
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->hatch:I

    return-void
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 22
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->color:I

    return v0
.end method

.method public getHatch()I
    .locals 1

    .line 26
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->hatch:I

    return v0
.end method

.method public getStyle()I
    .locals 1

    .line 18
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;->style:I

    return v0
.end method
