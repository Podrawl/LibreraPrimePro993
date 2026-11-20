.class public Lcom/artifex/mupdf/fitz/Page;
.super Ljava/lang/Object;
.source "Page.java"


# static fields
.field public static final ART_BOX:I = 0x4

.field public static final BLEED_BOX:I = 0x2

.field public static final CROP_BOX:I = 0x1

.field public static final MEDIA_BOX:I = 0x0

.field public static final TRIM_BOX:I = 0x3

.field public static final UNKNOWN_BOX:I = 0x5


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Page;->pointer:J

    return-void
.end method

.method private native getBoundsNative(I)Lcom/artifex/mupdf/fitz/Rect;
.end method


# virtual methods
.method public createLink(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/LinkDestination;)Lcom/artifex/mupdf/fitz/Link;
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Page;->getDocument()Lcom/artifex/mupdf/fitz/Document;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/artifex/mupdf/fitz/Document;->formatLinkURI(Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/Page;->createLink(Lcom/artifex/mupdf/fitz/Rect;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Link;

    move-result-object p1

    return-object p1
.end method

.method public native createLink(Lcom/artifex/mupdf/fitz/Rect;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Link;
.end method

.method public native deleteLink(Lcom/artifex/mupdf/fitz/Link;)V
.end method

.method public destroy()V
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Page;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public getBounds()Lcom/artifex/mupdf/fitz/Rect;
    .locals 1

    const/4 v0, 0x1

    .line 57
    invoke-direct {p0, v0}, Lcom/artifex/mupdf/fitz/Page;->getBoundsNative(I)Lcom/artifex/mupdf/fitz/Rect;

    move-result-object v0

    return-object v0
.end method

.method public getBounds(I)Lcom/artifex/mupdf/fitz/Rect;
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/Page;->getBoundsNative(I)Lcom/artifex/mupdf/fitz/Rect;

    move-result-object p1

    return-object p1
.end method

.method public native getDocument()Lcom/artifex/mupdf/fitz/Document;
.end method

.method public native getLabel()Ljava/lang/String;
.end method

.method public native getLinks()[Lcom/artifex/mupdf/fitz/Link;
.end method

.method public run(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;)V
    .locals 1

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p0, p1, p2, v0}, Lcom/artifex/mupdf/fitz/Page;->run(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Cookie;)V

    return-void
.end method

.method public native run(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Cookie;)V
.end method

.method public native runPageAnnots(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Cookie;)V
.end method

.method public native runPageContents(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Cookie;)V
.end method

.method public native runPageWidgets(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/Cookie;)V
.end method

.method public native search(Ljava/lang/String;)[[Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native textAsHtml()[B
.end method

.method public toDisplayList()Lcom/artifex/mupdf/fitz/DisplayList;
    .locals 1

    const/4 v0, 0x1

    .line 78
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/Page;->toDisplayList(Z)Lcom/artifex/mupdf/fitz/DisplayList;

    move-result-object v0

    return-object v0
.end method

.method public native toDisplayList(Z)Lcom/artifex/mupdf/fitz/DisplayList;
.end method

.method public toPixmap(Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;Z)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 1

    const/4 v0, 0x1

    .line 73
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/Page;->toPixmap(Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;ZZ)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p1

    return-object p1
.end method

.method public native toPixmap(Lcom/artifex/mupdf/fitz/Matrix;Lcom/artifex/mupdf/fitz/ColorSpace;ZZ)Lcom/artifex/mupdf/fitz/Pixmap;
.end method

.method public toStructuredText()Lcom/artifex/mupdf/fitz/StructuredText;
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/Page;->toStructuredText(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/StructuredText;

    move-result-object v0

    return-object v0
.end method

.method public native toStructuredText(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/StructuredText;
.end method
