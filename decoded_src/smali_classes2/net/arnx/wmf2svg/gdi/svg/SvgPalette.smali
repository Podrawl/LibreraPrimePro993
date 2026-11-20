.class Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;
.super Lnet/arnx/wmf2svg/gdi/svg/SvgObject;
.source "SvgPalette.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiPalette;


# instance fields
.field private entries:[I

.field private version:I


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;I[I)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    .line 14
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;->version:I

    .line 15
    iput-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;->entries:[I

    return-void
.end method


# virtual methods
.method public getEntries()[I
    .locals 1

    .line 23
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;->entries:[I

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .line 19
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPalette;->version:I

    return v0
.end method
