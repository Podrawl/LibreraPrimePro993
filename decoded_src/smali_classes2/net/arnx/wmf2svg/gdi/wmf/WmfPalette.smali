.class Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;
.super Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.source "WmfPalette.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiPalette;


# instance fields
.field private entries:[I

.field private version:I


# direct methods
.method public constructor <init>(II[I)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;-><init>(I)V

    .line 11
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->version:I

    .line 12
    iput-object p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->entries:[I

    return-void
.end method


# virtual methods
.method public getEntries()[I
    .locals 1

    .line 20
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->entries:[I

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .line 16
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfPalette;->version:I

    return v0
.end method
