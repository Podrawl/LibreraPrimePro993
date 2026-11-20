.class public abstract Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;
.super Lorg/ebookdroid/core/codec/AbstractCodecContext;
.source "MuPdfContext.java"


# static fields
.field public static final NATIVE_BITMAP_CFG:Landroid/graphics/Bitmap$Config;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;->NATIVE_BITMAP_CFG:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lorg/ebookdroid/core/codec/AbstractCodecContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 18
    sget-object v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;->NATIVE_BITMAP_CFG:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method public isParallelPageAccessAvailable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
