.class public Lcom/artifex/mupdf/fitz/PDFPage;
.super Lcom/artifex/mupdf/fitz/Page;
.source "PDFPage.java"


# static fields
.field public static final REDACT_IMAGE_NONE:I = 0x0

.field public static final REDACT_IMAGE_PIXELS:I = 0x2

.field public static final REDACT_IMAGE_REMOVE:I = 0x1

.field public static final REDACT_IMAGE_REMOVE_UNLESS_INVISIBLE:I = 0x3

.field public static final REDACT_LINE_ART_NONE:I = 0x0

.field public static final REDACT_LINE_ART_REMOVE_IF_COVERED:I = 0x1

.field public static final REDACT_LINE_ART_REMOVE_IF_TOUCHED:I = 0x2

.field public static final REDACT_TEXT_NONE:I = 0x1

.field public static final REDACT_TEXT_REMOVE:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/Page;-><init>(J)V

    return-void
.end method


# virtual methods
.method public activateWidgetAt(FF)Lcom/artifex/mupdf/fitz/PDFWidget;
    .locals 5

    .line 69
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFPage;->getWidgets()[Lcom/artifex/mupdf/fitz/PDFWidget;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 70
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->getBounds()Lcom/artifex/mupdf/fitz/Rect;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Lcom/artifex/mupdf/fitz/Rect;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 71
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->eventEnter()V

    .line 72
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->eventDown()V

    .line 73
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->eventFocus()V

    .line 74
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->eventUp()V

    .line 75
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->eventExit()V

    .line 76
    invoke-virtual {v3}, Lcom/artifex/mupdf/fitz/PDFWidget;->eventBlur()V

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public applyRedactions()Z
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 53
    invoke-virtual {p0, v2, v0, v1, v1}, Lcom/artifex/mupdf/fitz/PDFPage;->applyRedactions(ZIII)Z

    move-result v0

    return v0
.end method

.method public applyRedactions(ZI)Z
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/artifex/mupdf/fitz/PDFPage;->applyRedactions(ZIII)Z

    move-result p1

    return p1
.end method

.method public applyRedactions(ZII)Z
    .locals 1

    const/4 v0, 0x0

    .line 61
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/PDFPage;->applyRedactions(ZIII)Z

    move-result p1

    return p1
.end method

.method public native applyRedactions(ZIII)Z
.end method

.method public native createAnnotation(I)Lcom/artifex/mupdf/fitz/PDFAnnotation;
.end method

.method public createLinkFit(Lcom/artifex/mupdf/fitz/Rect;I)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-static {v0, p2}, Lcom/artifex/mupdf/fitz/LinkDestination;->Fit(II)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkFitB(Lcom/artifex/mupdf/fitz/Rect;I)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 91
    invoke-static {v0, p2}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitB(II)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkFitBH(Lcom/artifex/mupdf/fitz/Rect;IF)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 109
    invoke-static {v0, p2, p3}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitBH(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkFitBV(Lcom/artifex/mupdf/fitz/Rect;IF)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 103
    invoke-static {v0, p2, p3}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitBV(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkFitH(Lcom/artifex/mupdf/fitz/Rect;IF)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 106
    invoke-static {v0, p2, p3}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitH(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkFitR(Lcom/artifex/mupdf/fitz/Rect;IFFFF)Lcom/artifex/mupdf/fitz/Link;
    .locals 6

    const/4 v0, 0x0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    .line 97
    invoke-static/range {v0 .. v5}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitR(IIFFFF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkFitV(Lcom/artifex/mupdf/fitz/Rect;IF)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 100
    invoke-static {v0, p2, p3}, Lcom/artifex/mupdf/fitz/LinkDestination;->FitV(IIF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public createLinkXYZ(Lcom/artifex/mupdf/fitz/Rect;IFFF)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-static {v0, p2, p3, p4, p5}, Lcom/artifex/mupdf/fitz/LinkDestination;->XYZ(IIFFF)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFPage;->createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public native createSignature()Lcom/artifex/mupdf/fitz/PDFWidget;
.end method

.method public native deleteAnnotation(Lcom/artifex/mupdf/fitz/PDFAnnotation;)V
.end method

.method public native getAnnotations()[Lcom/artifex/mupdf/fitz/PDFAnnotation;
.end method

.method public native getObject()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native getTransform()Lcom/artifex/mupdf/fitz/Matrix;
.end method

.method public native getWidgets()[Lcom/artifex/mupdf/fitz/PDFWidget;
.end method

.method public setCropBox(Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 1

    const/4 v0, 0x1

    .line 115
    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/PDFPage;->setPageBox(ILcom/artifex/mupdf/fitz/Rect;)V

    return-void
.end method

.method public native setPageBox(ILcom/artifex/mupdf/fitz/Rect;)V
.end method

.method public native update()Z
.end method
