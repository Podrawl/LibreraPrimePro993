.class public final enum Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;
.super Ljava/lang/Enum;
.source "ColorParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/ColorParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RenderingIntent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

.field public static final enum ABSOLUTE_COLORIMETRIC:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

.field public static final enum PERCEPTUAL:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

.field public static final enum RELATIVE_COLORIMETRIC:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

.field public static final enum SATURATION:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;


# direct methods
.method private static synthetic $values()[Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;
    .locals 4

    .line 27
    sget-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->PERCEPTUAL:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    sget-object v1, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->RELATIVE_COLORIMETRIC:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    sget-object v2, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->SATURATION:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    sget-object v3, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->ABSOLUTE_COLORIMETRIC:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    filled-new-array {v0, v1, v2, v3}, [Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 28
    new-instance v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    const-string v1, "PERCEPTUAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->PERCEPTUAL:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    .line 29
    new-instance v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    const-string v1, "RELATIVE_COLORIMETRIC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->RELATIVE_COLORIMETRIC:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    .line 30
    new-instance v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    const-string v1, "SATURATION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->SATURATION:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    .line 31
    new-instance v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    const-string v1, "ABSOLUTE_COLORIMETRIC"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->ABSOLUTE_COLORIMETRIC:Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    .line 27
    invoke-static {}, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->$values()[Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    move-result-object v0

    sput-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->$VALUES:[Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 27
    const-class v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    return-object p0
.end method

.method public static values()[Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;
    .locals 1

    .line 27
    sget-object v0, Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->$VALUES:[Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    invoke-virtual {v0}, [Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/artifex/mupdf/fitz/ColorParams$RenderingIntent;

    return-object v0
.end method
