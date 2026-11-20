.class public Lcom/artifex/mupdf/fitz/LinkDestination;
.super Lcom/artifex/mupdf/fitz/Location;
.source "LinkDestination.java"


# static fields
.field public static final LINK_DEST_FIT:I = 0x0

.field public static final LINK_DEST_FIT_B:I = 0x1

.field public static final LINK_DEST_FIT_BH:I = 0x3

.field public static final LINK_DEST_FIT_BV:I = 0x5

.field public static final LINK_DEST_FIT_H:I = 0x2

.field public static final LINK_DEST_FIT_R:I = 0x6

.field public static final LINK_DEST_FIT_V:I = 0x4

.field public static final LINK_DEST_XYZ:I = 0x7


# instance fields
.field public height:F

.field public type:I

.field public width:F

.field public x:F

.field public y:F

.field public zoom:F


# direct methods
.method public constructor <init>(IIIFFFFF)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    .line 51
    iput p3, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->type:I

    .line 52
    iput p4, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->x:F

    .line 53
    iput p5, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->y:F

    .line 54
    iget p1, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->width:F

    iput p1, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->width:F

    .line 55
    iget p1, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->height:F

    iput p1, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->height:F

    .line 56
    iput p8, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->zoom:F

    return-void
.end method

.method public static Fit(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 61
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v3, 0x0

    const/high16 v4, 0x7fc00000    # Float.NaN

    const/high16 v5, 0x7fc00000    # Float.NaN

    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static FitB(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 66
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v3, 0x1

    const/high16 v4, 0x7fc00000    # Float.NaN

    const/high16 v5, 0x7fc00000    # Float.NaN

    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static FitBH(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 97
    invoke-static {p0, p1, v0}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitBH(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static FitBH(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 101
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v3, 0x3

    const/high16 v4, 0x7fc00000    # Float.NaN

    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    move v5, p2

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static FitBV(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 115
    invoke-static {p0, p1, v0}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitBV(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static FitBV(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 119
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v3, 0x5

    const/high16 v5, 0x7fc00000    # Float.NaN

    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    move v4, p2

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static FitH(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 88
    invoke-static {p0, p1, v0}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitH(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static FitH(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 92
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v3, 0x2

    const/high16 v4, 0x7fc00000    # Float.NaN

    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    move v5, p2

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static FitR(IIFFFF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 124
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/4 v3, 0x6

    const/high16 v8, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static FitV(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 106
    invoke-static {p0, p1, v0}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitV(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static FitV(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 110
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v3, 0x4

    const/high16 v5, 0x7fc00000    # Float.NaN

    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p0

    move v2, p1

    move v4, p2

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method

.method public static XYZ(II)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 71
    invoke-static {p0, p1, v0, v0, v0}, Lcom/artifex/mupdf/fitz/LinkDestination;->XYZ(IIFFF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static XYZ(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 75
    invoke-static {p0, p1, v0, v0, p2}, Lcom/artifex/mupdf/fitz/LinkDestination;->XYZ(IIFFF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static XYZ(IIFF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 79
    invoke-static {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/LinkDestination;->XYZ(IIFFF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p0

    return-object p0
.end method

.method public static XYZ(IIFFF)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 9

    .line 83
    new-instance v0, Lcom/artifex/mupdf/fitz/LinkDestination;

    const/high16 v6, 0x7fc00000    # Float.NaN

    const/high16 v7, 0x7fc00000    # Float.NaN

    const/4 v3, 0x7

    move v1, p0

    move v2, p1

    move v4, p2

    move v5, p3

    move v8, p4

    invoke-direct/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/LinkDestination;-><init>(IIIFFFFF)V

    return-object v0
.end method


# virtual methods
.method public hasHeight()Z
    .locals 1

    .line 131
    iget v0, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->height:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hasWidth()Z
    .locals 1

    .line 130
    iget v0, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->width:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hasX()Z
    .locals 1

    .line 127
    iget v0, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->x:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hasY()Z
    .locals 1

    .line 128
    iget v0, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->y:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hasZoom()Z
    .locals 2

    .line 129
    iget v0, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->zoom:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/artifex/mupdf/fitz/LinkDestination;->zoom:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
