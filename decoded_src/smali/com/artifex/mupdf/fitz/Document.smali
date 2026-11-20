.class public Lcom/artifex/mupdf/fitz/Document;
.super Ljava/lang/Object;
.source "Document.java"


# static fields
.field public static final META_ENCRYPTION:Ljava/lang/String; = "encryption"

.field public static final META_FORMAT:Ljava/lang/String; = "format"

.field public static final META_INFO_AUTHOR:Ljava/lang/String; = "info:Author"

.field public static final META_INFO_CREATIONDATE:Ljava/lang/String; = "info:CreationDate"

.field public static final META_INFO_CREATOR:Ljava/lang/String; = "info:Creator"

.field public static final META_INFO_KEYWORDS:Ljava/lang/String; = "info:Keywords"

.field public static final META_INFO_MODIFICATIONDATE:Ljava/lang/String; = "info:ModDate"

.field public static final META_INFO_PRODUCER:Ljava/lang/String; = "info:Producer"

.field public static final META_INFO_SUBJECT:Ljava/lang/String; = "info:Subject"

.field public static final META_INFO_TITLE:Ljava/lang/String; = "info:Title"

.field public static final PERMISSION_ACCESSBILITY:I = 0x79

.field public static final PERMISSION_ANNOTATE:I = 0x6e

.field public static final PERMISSION_ASSEMBLE:I = 0x61

.field public static final PERMISSION_COPY:I = 0x63

.field public static final PERMISSION_EDIT:I = 0x65

.field public static final PERMISSION_FORM:I = 0x66

.field public static final PERMISSION_PRINT:I = 0x70

.field public static final PERMISSION_PRINT_HQ:I = 0x68


# instance fields
.field protected pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Document;->pointer:J

    return-void
.end method

.method public static openDocument(Lcom/artifex/mupdf/fitz/SeekableInputStream;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Document;
    .locals 1

    const/4 v0, 0x0

    .line 80
    invoke-static {p1, p0, v0}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithStream(Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method public static openDocument(Lcom/artifex/mupdf/fitz/SeekableInputStream;Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;
    .locals 0

    .line 84
    invoke-static {p1, p0, p2}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithStream(Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method public static openDocument(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Document;
    .locals 1

    const/4 v0, 0x0

    .line 60
    invoke-static {p0, v0}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithPath(Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method public static openDocument(Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;
    .locals 0

    .line 68
    invoke-static {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithPathAndStream(Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method public static openDocument(Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Document;
    .locals 0

    .line 64
    invoke-static {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithPath(Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method public static openDocument([BLjava/lang/String;)Lcom/artifex/mupdf/fitz/Document;
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-static {p1, p0, v0}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithBuffer(Ljava/lang/String;[B[B)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method public static openDocument([BLjava/lang/String;[B)Lcom/artifex/mupdf/fitz/Document;
    .locals 0

    .line 76
    invoke-static {p1, p0, p2}, Lcom/artifex/mupdf/fitz/Document;->openNativeWithBuffer(Ljava/lang/String;[B[B)Lcom/artifex/mupdf/fitz/Document;

    move-result-object p0

    return-object p0
.end method

.method protected static native openNativeWithBuffer(Ljava/lang/String;[B[B)Lcom/artifex/mupdf/fitz/Document;
.end method

.method protected static native openNativeWithPath(Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Document;
.end method

.method protected static native openNativeWithPathAndStream(Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;
.end method

.method protected static native openNativeWithStream(Ljava/lang/String;Lcom/artifex/mupdf/fitz/SeekableInputStream;Lcom/artifex/mupdf/fitz/SeekableInputStream;)Lcom/artifex/mupdf/fitz/Document;
.end method

.method public static native recognize(Ljava/lang/String;)Z
.end method


# virtual methods
.method public native authenticatePassword(Ljava/lang/String;)Z
.end method

.method public clampLocation(Lcom/artifex/mupdf/fitz/Location;)Lcom/artifex/mupdf/fitz/Location;
    .locals 4

    .line 155
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    .line 156
    iget v1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    .line 157
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v2

    const/4 v3, 0x0

    if-gez v0, :cond_0

    move v0, v3

    :cond_0
    if-lt v0, v2, :cond_1

    add-int/lit8 v0, v2, -0x1

    .line 160
    :cond_1
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v2

    if-gez v1, :cond_2

    move v1, v3

    :cond_2
    if-lt v1, v2, :cond_3

    add-int/lit8 v1, v2, -0x1

    .line 163
    :cond_3
    iget v2, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    if-ne v2, v0, :cond_4

    iget v2, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    if-ne v2, v1, :cond_4

    return-object p1

    .line 165
    :cond_4
    new-instance p1, Lcom/artifex/mupdf/fitz/Location;

    invoke-direct {p1, v0, v1}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object p1
.end method

.method public native countChapters()I
.end method

.method public countPages()I
    .locals 4

    .line 102
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 104
    invoke-virtual {p0, v1}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public native countPages(I)I
.end method

.method public destroy()V
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native findBookmark(J)Lcom/artifex/mupdf/fitz/Location;
.end method

.method public native formatLinkURI(Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;
.end method

.method public native getMetaData(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public native hasPermission(I)Z
.end method

.method public isPDF()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public native isReflowable()Z
.end method

.method public native isUnencryptedPDF()Z
.end method

.method public lastPage()Lcom/artifex/mupdf/fitz/Location;
    .locals 3

    .line 125
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 126
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v1

    .line 127
    new-instance v2, Lcom/artifex/mupdf/fitz/Location;

    add-int/lit8 v1, v1, -0x1

    invoke-direct {v2, v0, v1}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object v2
.end method

.method public native layout(FFF)V
.end method

.method public native loadOutline()[Lcom/artifex/mupdf/fitz/Outline;
.end method

.method public loadPage(I)Lcom/artifex/mupdf/fitz/Page;
    .locals 4

    .line 114
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 116
    invoke-virtual {p0, v1}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v3

    add-int/2addr v3, v2

    if-ge p1, v3, :cond_0

    sub-int/2addr p1, v2

    .line 118
    invoke-virtual {p0, v1, p1}, Lcom/artifex/mupdf/fitz/Document;->loadPage(II)Lcom/artifex/mupdf/fitz/Page;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    move v2, v3

    goto :goto_0

    .line 121
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "page number out of range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public native loadPage(II)Lcom/artifex/mupdf/fitz/Page;
.end method

.method public loadPage(Lcom/artifex/mupdf/fitz/Location;)Lcom/artifex/mupdf/fitz/Page;
    .locals 1

    .line 109
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/Document;->loadPage(II)Lcom/artifex/mupdf/fitz/Page;

    move-result-object p1

    return-object p1
.end method

.method public locationFromPageNumber(I)Lcom/artifex/mupdf/fitz/Location;
    .locals 5

    .line 169
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v0

    const/4 v1, 0x0

    if-gez p1, :cond_0

    move p1, v1

    :cond_0
    move v2, v1

    move v3, v2

    :goto_0
    if-ge v1, v0, :cond_2

    .line 174
    invoke-virtual {p0, v1}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v2

    add-int v4, v3, v2

    if-ge p1, v4, :cond_1

    .line 176
    new-instance v0, Lcom/artifex/mupdf/fitz/Location;

    sub-int/2addr p1, v3

    invoke-direct {v0, v1, p1}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    move v3, v4

    goto :goto_0

    .line 179
    :cond_2
    new-instance p1, Lcom/artifex/mupdf/fitz/Location;

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p1, v1, v2}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object p1
.end method

.method public native makeBookmark(II)J
.end method

.method public makeBookmark(Lcom/artifex/mupdf/fitz/Location;)J
    .locals 2

    .line 226
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    invoke-virtual {p0, v0, p1}, Lcom/artifex/mupdf/fitz/Document;->makeBookmark(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public native needsPassword()Z
.end method

.method public nextPage(Lcom/artifex/mupdf/fitz/Location;)Lcom/artifex/mupdf/fitz/Location;
    .locals 2

    .line 131
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v0

    .line 132
    iget v1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    add-int/lit8 v1, v1, 0x1

    if-ne v1, v0, :cond_1

    .line 133
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v0

    .line 134
    iget v1, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    add-int/lit8 v1, v1, 0x1

    if-ge v1, v0, :cond_0

    .line 135
    new-instance v0, Lcom/artifex/mupdf/fitz/Location;

    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    add-int/lit8 p1, p1, 0x1

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object v0

    :cond_0
    return-object p1

    .line 137
    :cond_1
    new-instance v0, Lcom/artifex/mupdf/fitz/Location;

    iget v1, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    add-int/lit8 p1, p1, 0x1

    invoke-direct {v0, v1, p1}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object v0
.end method

.method public native outlineIterator()Lcom/artifex/mupdf/fitz/OutlineIterator;
.end method

.method public native outputAccelerator(Lcom/artifex/mupdf/fitz/SeekableOutputStream;)V
.end method

.method public pageNumberFromLocation(Lcom/artifex/mupdf/fitz/Location;)I
    .locals 5

    .line 183
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Document;->countChapters()I

    move-result v0

    const/4 v1, -0x1

    if-nez p1, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_2

    .line 188
    iget v4, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    if-ne v2, v4, :cond_1

    .line 189
    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    add-int/2addr v3, p1

    return v3

    .line 190
    :cond_1
    invoke-virtual {p0, v2}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public previousPage(Lcom/artifex/mupdf/fitz/Location;)Lcom/artifex/mupdf/fitz/Location;
    .locals 2

    .line 143
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    if-nez v0, :cond_1

    .line 144
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    if-lez v0, :cond_0

    .line 145
    iget v0, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/Document;->countPages(I)I

    move-result v0

    .line 146
    new-instance v1, Lcom/artifex/mupdf/fitz/Location;

    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    add-int/lit8 p1, p1, -0x1

    add-int/lit8 v0, v0, -0x1

    invoke-direct {v1, p1, v0}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object v1

    :cond_0
    return-object p1

    .line 149
    :cond_1
    new-instance v0, Lcom/artifex/mupdf/fitz/Location;

    iget v1, p1, Lcom/artifex/mupdf/fitz/Location;->chapter:I

    iget p1, p1, Lcom/artifex/mupdf/fitz/Location;->page:I

    add-int/lit8 p1, p1, -0x1

    invoke-direct {v0, v1, p1}, Lcom/artifex/mupdf/fitz/Location;-><init>(II)V

    return-object v0
.end method

.method public resolveLink(Lcom/artifex/mupdf/fitz/Link;)Lcom/artifex/mupdf/fitz/Location;
    .locals 0

    .line 202
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/Link;->getURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->resolveLink(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Location;

    move-result-object p1

    return-object p1
.end method

.method public resolveLink(Lcom/artifex/mupdf/fitz/Outline;)Lcom/artifex/mupdf/fitz/Location;
    .locals 0

    .line 199
    iget-object p1, p1, Lcom/artifex/mupdf/fitz/Outline;->uri:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->resolveLink(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Location;

    move-result-object p1

    return-object p1
.end method

.method public native resolveLink(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Location;
.end method

.method public resolveLinkDestination(Lcom/artifex/mupdf/fitz/Link;)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 0

    .line 213
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/Link;->getURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->resolveLinkDestination(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p1

    return-object p1
.end method

.method public resolveLinkDestination(Lcom/artifex/mupdf/fitz/Outline;)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 0

    .line 210
    iget-object p1, p1, Lcom/artifex/mupdf/fitz/Outline;->uri:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->resolveLinkDestination(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p1

    return-object p1
.end method

.method public resolveLinkDestination(Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;)Lcom/artifex/mupdf/fitz/LinkDestination;
    .locals 0

    .line 207
    iget-object p1, p1, Lcom/artifex/mupdf/fitz/OutlineIterator$OutlineItem;->uri:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/Document;->resolveLinkDestination(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/LinkDestination;

    move-result-object p1

    return-object p1
.end method

.method public native resolveLinkDestination(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/LinkDestination;
.end method

.method public native saveAccelerator(Ljava/lang/String;)V
.end method

.method public native search(IILjava/lang/String;)[[Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native setMetaData(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public native supportsAccelerator()Z
.end method
