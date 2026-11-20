.class Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;
.super Lnet/arnx/wmf2svg/gdi/svg/SvgObject;
.source "SvgPatternBrush.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;


# instance fields
.field private bmp:[B


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;[B)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    .line 10
    iput-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;->bmp:[B

    return-void
.end method


# virtual methods
.method public getPattern()[B
    .locals 1

    .line 14
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPatternBrush;->bmp:[B

    return-object v0
.end method
