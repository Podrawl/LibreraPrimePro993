.class public abstract Lcom/artifex/mupdf/fitz/Device;
.super Ljava/lang/Object;
.source "Device.java"


# static fields
.field public static final BLEND_COLOR:I = 0xe

.field public static final BLEND_COLOR_BURN:I = 0x7

.field public static final BLEND_COLOR_DODGE:I = 0x6

.field public static final BLEND_DARKEN:I = 0x4

.field public static final BLEND_DIFFERENCE:I = 0xa

.field public static final BLEND_EXCLUSION:I = 0xb

.field public static final BLEND_HARD_LIGHT:I = 0x8

.field public static final BLEND_HUE:I = 0xc

.field public static final BLEND_LIGHTEN:I = 0x5

.field public static final BLEND_LUMINOSITY:I = 0xf

.field public static final BLEND_MULTIPLY:I = 0x1

.field public static final BLEND_NORMAL:I = 0x0

.field public static final BLEND_OVERLAY:I = 0x3

.field public static final BLEND_SATURATION:I = 0xd

.field public static final BLEND_SCREEN:I = 0x2

.field public static final BLEND_SOFT_LIGHT:I = 0x9

.field public static final DEVICE_FLAG_BBOX_DEFINED:I = 0x800

.field public static final DEVICE_FLAG_COLOR:I = 0x2

.field public static final DEVICE_FLAG_DASHCAP_UNDEFINED:I = 0x40

.field public static final DEVICE_FLAG_ENDCAP_UNDEFINED:I = 0x80

.field public static final DEVICE_FLAG_FILLCOLOR_UNDEFINED:I = 0x8

.field public static final DEVICE_FLAG_GRIDFIT_AS_TILED:I = 0x1000

.field public static final DEVICE_FLAG_LINEJOIN_UNDEFINED:I = 0x100

.field public static final DEVICE_FLAG_LINEWIDTH_UNDEFINED:I = 0x400

.field public static final DEVICE_FLAG_MASK:I = 0x1

.field public static final DEVICE_FLAG_MITERLIMIT_UNDEFINED:I = 0x200

.field public static final DEVICE_FLAG_STARTCAP_UNDEFINED:I = 0x20

.field public static final DEVICE_FLAG_STROKECOLOR_UNDEFINED:I = 0x10

.field public static final DEVICE_FLAG_UNCACHEABLE:I = 0x4

.field public static final METATEXT_ABBREVIATION:I = 0x2

.field public static final METATEXT_ACTUALTEXT:I = 0x0

.field public static final METATEXT_ALT:I = 0x1

.field public static final METATEXT_TITLE:I = 0x3

.field public static final STRUCTURE_ANNOT:I = 0x2b

.field public static final STRUCTURE_ART:I = 0x2

.field public static final STRUCTURE_ARTIFACT:I = 0x38

.field public static final STRUCTURE_ASIDE:I = 0xd

.field public static final STRUCTURE_BIBENTRY:I = 0x28

.field public static final STRUCTURE_BLOCKQUOTE:I = 0x5

.field public static final STRUCTURE_CAPTION:I = 0x6

.field public static final STRUCTURE_CODE:I = 0x29

.field public static final STRUCTURE_DIV:I = 0x4

.field public static final STRUCTURE_DOCUMENT:I = 0x0

.field public static final STRUCTURE_DOCUMENTFRAGMENT:I = 0xc

.field public static final STRUCTURE_EM:I = 0x2c

.field public static final STRUCTURE_FENOTE:I = 0xf

.field public static final STRUCTURE_FIGURE:I = 0x35

.field public static final STRUCTURE_FORM:I = 0x37

.field public static final STRUCTURE_FORMULA:I = 0x36

.field public static final STRUCTURE_H:I = 0x12

.field public static final STRUCTURE_H1:I = 0x13

.field public static final STRUCTURE_H2:I = 0x14

.field public static final STRUCTURE_H3:I = 0x15

.field public static final STRUCTURE_H4:I = 0x16

.field public static final STRUCTURE_H5:I = 0x17

.field public static final STRUCTURE_H6:I = 0x18

.field public static final STRUCTURE_INDEX:I = 0x9

.field public static final STRUCTURE_INVALID:I = -0x1

.field public static final STRUCTURE_LABEL:I = 0x1b

.field public static final STRUCTURE_LINK:I = 0x2a

.field public static final STRUCTURE_LIST:I = 0x19

.field public static final STRUCTURE_LISTBODY:I = 0x1c

.field public static final STRUCTURE_LISTITEM:I = 0x1a

.field public static final STRUCTURE_NONSTRUCT:I = 0xa

.field public static final STRUCTURE_NOTE:I = 0x26

.field public static final STRUCTURE_P:I = 0x11

.field public static final STRUCTURE_PART:I = 0x1

.field public static final STRUCTURE_PRIVATE:I = 0xb

.field public static final STRUCTURE_QUOTE:I = 0x25

.field public static final STRUCTURE_RB:I = 0x2f

.field public static final STRUCTURE_REFERENCE:I = 0x27

.field public static final STRUCTURE_RP:I = 0x31

.field public static final STRUCTURE_RT:I = 0x30

.field public static final STRUCTURE_RUBY:I = 0x2e

.field public static final STRUCTURE_SECT:I = 0x3

.field public static final STRUCTURE_SPAN:I = 0x24

.field public static final STRUCTURE_STRONG:I = 0x2d

.field public static final STRUCTURE_SUB:I = 0x10

.field public static final STRUCTURE_TABLE:I = 0x1d

.field public static final STRUCTURE_TBODY:I = 0x22

.field public static final STRUCTURE_TD:I = 0x20

.field public static final STRUCTURE_TFOOT:I = 0x23

.field public static final STRUCTURE_TH:I = 0x1f

.field public static final STRUCTURE_THEAD:I = 0x21

.field public static final STRUCTURE_TITLE:I = 0xe

.field public static final STRUCTURE_TOC:I = 0x7

.field public static final STRUCTURE_TOCI:I = 0x8

.field public static final STRUCTURE_TR:I = 0x1e

.field public static final STRUCTURE_WARICHU:I = 0x32

.field public static final STRUCTURE_WP:I = 0x34

.field public static final STRUCTURE_WT:I = 0x33


# instance fields
.field protected pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-direct {p0}, Lcom/artifex/mupdf/fitz/Device;->newNative()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/Device;->pointer:J

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Device;->pointer:J

    return-void
.end method

.method private native newNative()J
.end method


# virtual methods
.method public abstract beginGroup(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/ColorSpace;ZZIF)V
.end method

.method public abstract beginLayer(Ljava/lang/String;)V
.end method

.method public abstract beginMask(Lcom/artifex/mupdf/fitz/Rect;ZLcom/artifex/mupdf/fitz/ColorSpace;[FI)V
.end method

.method public abstract beginMetatext(ILjava/lang/String;)V
.end method

.method public abstract beginStructure(ILjava/lang/String;I)V
.end method

.method public abstract beginTile(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/Rect;FFLcom/artifex/mupdf/fitz/Matrix;I)I
.end method

.method public abstract clipImageMask(Lcom/artifex/mupdf/fitz/Image;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public abstract clipPath(Lcom/artifex/mupdf/fitz/Path;ZLcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public abstract clipStrokePath(Lcom/artifex/mupdf/fitz/Path;Lcom/artifex/mupdf/fitz/StrokeState;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public abstract clipStrokeText(Lcom/artifex/mupdf/fitz/Text;Lcom/artifex/mupdf/fitz/StrokeState;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public abstract clipText(Lcom/artifex/mupdf/fitz/Text;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public abstract close()V
.end method

.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Device;->finalize()V

    return-void
.end method

.method public abstract endGroup()V
.end method

.method public abstract endLayer()V
.end method

.method public abstract endMask()V
.end method

.method public abstract endMetatext()V
.end method

.method public abstract endStructure()V
.end method

.method public abstract endTile()V
.end method

.method public abstract fillImage(Lcom/artifex/mupdf/fitz/Image;Lcom/artifex/mupdf/fitz/Matrix;FI)V
.end method

.method public abstract fillImageMask(Lcom/artifex/mupdf/fitz/Image;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;[FFI)V
.end method

.method public abstract fillPath(Lcom/artifex/mupdf/fitz/Path;ZLcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;[FFI)V
.end method

.method public abstract fillShade(Lcom/artifex/mupdf/fitz/Shade;Lcom/artifex/mupdf/fitz/Matrix;FI)V
.end method

.method public abstract fillText(Lcom/artifex/mupdf/fitz/Text;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;[FFI)V
.end method

.method protected native finalize()V
.end method

.method public abstract ignoreText(Lcom/artifex/mupdf/fitz/Text;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method public abstract popClip()V
.end method

.method public abstract renderFlags(II)V
.end method

.method public abstract setDefaultColorSpaces(Lcom/artifex/mupdf/fitz/DefaultColorSpaces;)V
.end method

.method public abstract strokePath(Lcom/artifex/mupdf/fitz/Path;Lcom/artifex/mupdf/fitz/StrokeState;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;[FFI)V
.end method

.method public abstract strokeText(Lcom/artifex/mupdf/fitz/Text;Lcom/artifex/mupdf/fitz/StrokeState;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;[FFI)V
.end method
