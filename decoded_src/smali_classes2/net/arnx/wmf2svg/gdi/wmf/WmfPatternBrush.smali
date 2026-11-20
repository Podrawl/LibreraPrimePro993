.class Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;
.super Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.source "WmfPatternBrush.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;


# instance fields
.field private image:[B


# direct methods
.method public constructor <init>(I[B)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;-><init>(I)V

    .line 10
    iput-object p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;->image:[B

    return-void
.end method


# virtual methods
.method public getPattern()[B
    .locals 1

    .line 14
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPatternBrush;->image:[B

    return-object v0
.end method
