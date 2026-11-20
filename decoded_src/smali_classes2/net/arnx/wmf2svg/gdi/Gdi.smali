.class public interface abstract Lnet/arnx/wmf2svg/gdi/Gdi;
.super Ljava/lang/Object;
.source "Gdi.java"


# static fields
.field public static final ABSOLUTE:I = 0x1

.field public static final ALTERNATE:I = 0x1

.field public static final ASPECT_FILTERING:I = 0x1

.field public static final BLACKNESS:J = 0x42L

.field public static final BLACKONWHITE:I = 0x2

.field public static final COLORONCOLOR:I = 0x3

.field public static final DIB_PAL_COLORS:I = 0x1

.field public static final DIB_RGB_COLORS:I = 0x0

.field public static final DSTINVERT:J = 0x550009L

.field public static final ETO_CLIPPED:I = 0x4

.field public static final ETO_GLYPH_INDEX:I = 0x10

.field public static final ETO_IGNORELANGUAGE:I = 0x1000

.field public static final ETO_NUMERICSLATIN:I = 0x800

.field public static final ETO_NUMERICSLOCAL:I = 0x400

.field public static final ETO_OPAQUE:I = 0x2

.field public static final ETO_PDY:I = 0x2000

.field public static final ETO_RTLREADING:I = 0x80

.field public static final HALFTONE:I = 0x4

.field public static final LAYOUT_BITMAPORIENTATIONPRESERVED:I = 0x8

.field public static final LAYOUT_RTL:I = 0x1

.field public static final MERGECOPY:J = 0xc000caL

.field public static final MERGEPAINT:J = 0xbb0226L

.field public static final MM_ANISOTROPIC:I = 0x8

.field public static final MM_HIENGLISH:I = 0x5

.field public static final MM_HIMETRIC:I = 0x3

.field public static final MM_ISOTROPIC:I = 0x7

.field public static final MM_LOENGLISH:I = 0x4

.field public static final MM_LOMETRIC:I = 0x2

.field public static final MM_TEXT:I = 0x1

.field public static final MM_TWIPS:I = 0x6

.field public static final NOTSRCCOPY:J = 0x330008L

.field public static final NOTSRCERASE:J = 0x1100a6L

.field public static final OPAQUE:I = 0x2

.field public static final PATCOPY:J = 0xf00021L

.field public static final PATINVERT:J = 0x5a0049L

.field public static final PATPAINT:J = 0xfb0a09L

.field public static final R2_BLACK:I = 0x1

.field public static final R2_COPYPEN:I = 0xd

.field public static final R2_MASKNOTPEN:I = 0x3

.field public static final R2_MASKPEN:I = 0x9

.field public static final R2_MASKPENNOT:I = 0x5

.field public static final R2_MERGENOTPEN:I = 0xc

.field public static final R2_MERGEPEN:I = 0xf

.field public static final R2_MERGEPENNOT:I = 0xe

.field public static final R2_NOP:I = 0xb

.field public static final R2_NOT:I = 0x6

.field public static final R2_NOTCOPYPEN:I = 0x4

.field public static final R2_NOTMASKPEN:I = 0x8

.field public static final R2_NOTMERGEPEN:I = 0x2

.field public static final R2_NOTXORPEN:I = 0xa

.field public static final R2_WHITE:I = 0x10

.field public static final R2_XORPEN:I = 0x7

.field public static final RELATIVE:I = 0x2

.field public static final SRCAND:J = 0x8800c6L

.field public static final SRCCOPY:J = 0xcc0020L

.field public static final SRCERASE:J = 0x440328L

.field public static final SRCINVERT:J = 0x660046L

.field public static final SRCPAINT:J = 0xee0086L

.field public static final STRETCH_ANDSCANS:I = 0x2

.field public static final STRETCH_DELETESCANS:I = 0x3

.field public static final STRETCH_HALFTONE:I = 0x4

.field public static final STRETCH_ORSCANS:I = 0x2

.field public static final TA_BASELINE:I = 0x18

.field public static final TA_BOTTOM:I = 0x8

.field public static final TA_CENTER:I = 0x6

.field public static final TA_LEFT:I = 0x0

.field public static final TA_NOUPDATECP:I = 0x0

.field public static final TA_RIGHT:I = 0x2

.field public static final TA_RTLREADING:I = 0x100

.field public static final TA_TOP:I = 0x0

.field public static final TA_UPDATECP:I = 0x1

.field public static final TRANSPARENT:I = 0x1

.field public static final VTA_BASELINE:I = 0x18

.field public static final VTA_CENTER:I = 0x6

.field public static final WHITENESS:J = 0xff0062L

.field public static final WHITEONBLACK:I = 0x2

.field public static final WINDING:I = 0x2


# virtual methods
.method public abstract animatePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V
.end method

.method public abstract arc(IIIIIIII)V
.end method

.method public abstract bitBlt([BIIIIIIJ)V
.end method

.method public abstract chord(IIIIIIII)V
.end method

.method public abstract createBrushIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiBrush;
.end method

.method public abstract createFontIndirect(IIIIIZZZIIIII[B)Lnet/arnx/wmf2svg/gdi/GdiFont;
.end method

.method public abstract createPalette(I[I)Lnet/arnx/wmf2svg/gdi/GdiPalette;
.end method

.method public abstract createPatternBrush([B)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;
.end method

.method public abstract createPenIndirect(III)Lnet/arnx/wmf2svg/gdi/GdiPen;
.end method

.method public abstract createRectRgn(IIII)Lnet/arnx/wmf2svg/gdi/GdiRegion;
.end method

.method public abstract deleteObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V
.end method

.method public abstract dibBitBlt([BIIIIIIJ)V
.end method

.method public abstract dibCreatePatternBrush([BI)Lnet/arnx/wmf2svg/gdi/GdiPatternBrush;
.end method

.method public abstract dibStretchBlt([BIIIIIIIIJ)V
.end method

.method public abstract ellipse(IIII)V
.end method

.method public abstract escape([B)V
.end method

.method public abstract excludeClipRect(IIII)I
.end method

.method public abstract extFloodFill(IIII)V
.end method

.method public abstract extTextOut(III[I[B[I)V
.end method

.method public abstract fillRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;)V
.end method

.method public abstract floodFill(III)V
.end method

.method public abstract footer()V
.end method

.method public abstract frameRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;Lnet/arnx/wmf2svg/gdi/GdiBrush;II)V
.end method

.method public abstract header()V
.end method

.method public abstract intersectClipRect(IIII)V
.end method

.method public abstract invertRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
.end method

.method public abstract lineTo(II)V
.end method

.method public abstract moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract offsetClipRgn(II)V
.end method

.method public abstract offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract paintRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
.end method

.method public abstract patBlt(IIIIJ)V
.end method

.method public abstract pie(IIIIIIII)V
.end method

.method public abstract placeableHeader(IIIII)V
.end method

.method public abstract polyPolygon([[Lnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract polygon([Lnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract polyline([Lnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract realizePalette()V
.end method

.method public abstract rectangle(IIII)V
.end method

.method public abstract resizePalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;)V
.end method

.method public abstract restoreDC(I)V
.end method

.method public abstract roundRect(IIIIII)V
.end method

.method public abstract scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
.end method

.method public abstract scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
.end method

.method public abstract selectClipRgn(Lnet/arnx/wmf2svg/gdi/GdiRegion;)V
.end method

.method public abstract selectObject(Lnet/arnx/wmf2svg/gdi/GdiObject;)V
.end method

.method public abstract selectPalette(Lnet/arnx/wmf2svg/gdi/GdiPalette;Z)V
.end method

.method public abstract setBkColor(I)V
.end method

.method public abstract setBkMode(I)V
.end method

.method public abstract setDIBitsToDevice(IIIIIIII[BI)V
.end method

.method public abstract setLayout(J)V
.end method

.method public abstract setMapMode(I)V
.end method

.method public abstract setMapperFlags(J)V
.end method

.method public abstract setPaletteEntries(Lnet/arnx/wmf2svg/gdi/GdiPalette;I[I)V
.end method

.method public abstract setPixel(III)V
.end method

.method public abstract setPolyFillMode(I)V
.end method

.method public abstract setROP2(I)V
.end method

.method public abstract setRelAbs(I)V
.end method

.method public abstract setStretchBltMode(I)V
.end method

.method public abstract setTextAlign(I)V
.end method

.method public abstract setTextCharacterExtra(I)V
.end method

.method public abstract setTextColor(I)V
.end method

.method public abstract setTextJustification(II)V
.end method

.method public abstract setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
.end method

.method public abstract setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract setWindowExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
.end method

.method public abstract setWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
.end method

.method public abstract seveDC()V
.end method

.method public abstract stretchBlt([BIIIIIIIIJ)V
.end method

.method public abstract stretchDIBits(IIIIIIII[BIJ)V
.end method

.method public abstract textOut(II[B)V
.end method
