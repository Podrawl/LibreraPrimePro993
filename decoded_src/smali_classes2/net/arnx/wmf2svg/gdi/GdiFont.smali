.class public interface abstract Lnet/arnx/wmf2svg/gdi/GdiFont;
.super Ljava/lang/Object;
.source "GdiFont.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiObject;


# static fields
.field public static final ANSI_CHARSET:I = 0x0

.field public static final ANTIALIASED_QUALITY:I = 0x4

.field public static final ARABIC_CHARSET:I = 0xb2

.field public static final BALTIC_CHARSET:I = 0xba

.field public static final CHINESEBIG5_CHARSET:I = 0x88

.field public static final CLEARTYPE_QUALITY:I = 0x5

.field public static final CLIP_CHARACTER_PRECIS:I = 0x1

.field public static final CLIP_DEFAULT_PRECIS:I = 0x0

.field public static final CLIP_EMBEDDED:I = 0x80

.field public static final CLIP_LH_ANGLES:I = 0x10

.field public static final CLIP_MASK:I = 0xf

.field public static final CLIP_STROKE_PRECIS:I = 0x2

.field public static final CLIP_TT_ALWAYS:I = 0x20

.field public static final DEFAULT_CHARSET:I = 0x1

.field public static final DEFAULT_PITCH:I = 0x0

.field public static final DEFAULT_QUALITY:I = 0x0

.field public static final DRAFT_QUALITY:I = 0x1

.field public static final EASTEUROPE_CHARSET:I = 0xee

.field public static final FF_DECORATIVE:I = 0x50

.field public static final FF_DONTCARE:I = 0x0

.field public static final FF_MODERN:I = 0x30

.field public static final FF_ROMAN:I = 0x10

.field public static final FF_SCRIPT:I = 0x40

.field public static final FF_SWISS:I = 0x20

.field public static final FIXED_PITCH:I = 0x1

.field public static final FW_BLACK:I = 0x384

.field public static final FW_BOLD:I = 0x2bc

.field public static final FW_DEMIBOLD:I = 0x258

.field public static final FW_DONTCARE:I = 0x0

.field public static final FW_EXTRABOLD:I = 0x320

.field public static final FW_EXTRALIGHT:I = 0xc8

.field public static final FW_HEAVY:I = 0x384

.field public static final FW_LIGHT:I = 0x12c

.field public static final FW_MEDIUM:I = 0x1f4

.field public static final FW_NORMAL:I = 0x190

.field public static final FW_REGULAR:I = 0x190

.field public static final FW_SEMIBOLD:I = 0x258

.field public static final FW_THIN:I = 0x64

.field public static final FW_ULTRABOLD:I = 0x320

.field public static final FW_ULTRALIGHT:I = 0xc8

.field public static final GB2312_CHARSET:I = 0x86

.field public static final GREEK_CHARSET:I = 0xa1

.field public static final HANGUL_CHARSET:I = 0x81

.field public static final HEBREW_CHARSET:I = 0xb1

.field public static final JOHAB_CHARSET:I = 0x82

.field public static final MAC_CHARSET:I = 0x4d

.field public static final NONANTIALIASED_QUALITY:I = 0x3

.field public static final OEM_CHARSET:I = 0xff

.field public static final OUT_CHARACTER_PRECIS:I = 0x2

.field public static final OUT_DEFAULT_PRECIS:I = 0x0

.field public static final OUT_DEVICE_PRECIS:I = 0x5

.field public static final OUT_OUTLINE_PRECIS:I = 0x8

.field public static final OUT_RASTER_PRECIS:I = 0x6

.field public static final OUT_SCREEN_OUTLINE_PRECIS:I = 0x9

.field public static final OUT_STRING_PRECIS:I = 0x1

.field public static final OUT_STROKE_PRECIS:I = 0x3

.field public static final OUT_TT_ONLY_PRECIS:I = 0x7

.field public static final OUT_TT_PRECIS:I = 0x4

.field public static final PROOF_QUALITY:I = 0x2

.field public static final RUSSIAN_CHARSET:I = 0xcc

.field public static final SHIFTJIS_CHARSET:I = 0x80

.field public static final SYMBOL_CHARSET:I = 0x2

.field public static final THAI_CHARSET:I = 0xde

.field public static final TURKISH_CHARSET:I = 0xa2

.field public static final VARIABLE_PITCH:I = 0x2

.field public static final VIETNAMESE_CHARSET:I = 0xa3


# virtual methods
.method public abstract getCharset()I
.end method

.method public abstract getClipPrecision()I
.end method

.method public abstract getEscapement()I
.end method

.method public abstract getFaceName()Ljava/lang/String;
.end method

.method public abstract getHeight()I
.end method

.method public abstract getOrientation()I
.end method

.method public abstract getOutPrecision()I
.end method

.method public abstract getPitchAndFamily()I
.end method

.method public abstract getQuality()I
.end method

.method public abstract getWeight()I
.end method

.method public abstract getWidth()I
.end method

.method public abstract isItalic()Z
.end method

.method public abstract isStrikedOut()Z
.end method

.method public abstract isUnderlined()Z
.end method
