.class public Lcom/artifex/mupdf/fitz/PDFDocument;
.super Lcom/artifex/mupdf/fitz/Document;
.source "PDFDocument.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;,
        Lcom/artifex/mupdf/fitz/PDFDocument$JsEventListener;
    }
.end annotation


# static fields
.field public static final LANGUAGE_UNSET:I = 0x0

.field public static final LANGUAGE_ja:I = 0x25

.field public static final LANGUAGE_ko:I = 0x1a0

.field public static final LANGUAGE_ur:I = 0x1fb

.field public static final LANGUAGE_urd:I = 0xd5f

.field public static final LANGUAGE_zh:I = 0xf2

.field public static final LANGUAGE_zh_Hans:I = 0x370d

.field public static final LANGUAGE_zh_Hant:I = 0x39e6

.field public static final PAGE_LABEL_ALPHA_LC:I = 0x61

.field public static final PAGE_LABEL_ALPHA_UC:I = 0x41

.field public static final PAGE_LABEL_DECIMAL:I = 0x44

.field public static final PAGE_LABEL_NONE:I = 0x0

.field public static final PAGE_LABEL_ROMAN_LC:I = 0x72

.field public static final PAGE_LABEL_ROMAN_UC:I = 0x52


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 49
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 60
    invoke-static {}, Lcom/artifex/mupdf/fitz/PDFDocument;->newNative()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/artifex/mupdf/fitz/Document;-><init>(J)V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/Document;-><init>(J)V

    return-void
.end method

.method private native addPageBuffer(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method private native addPageString(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/PDFObject;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method private native addStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method private native addStreamString(Ljava/lang/String;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public static appendDestToURI(Ljava/lang/String;Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;
    .locals 0

    .line 242
    invoke-static {p0, p1}, Lcom/artifex/mupdf/fitz/PDFDocument;->appendExplicitDestToURI(Ljava/lang/String;Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static appendDestToURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 239
    invoke-static {p0, p1}, Lcom/artifex/mupdf/fitz/PDFDocument;->appendNamedDestToURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static native appendExplicitDestToURI(Ljava/lang/String;Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;
.end method

.method protected static native appendNamedDestToURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static formatURIFromPathAndDest(Ljava/lang/String;Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;
    .locals 0

    .line 235
    invoke-static {p0, p1}, Lcom/artifex/mupdf/fitz/PDFDocument;->formatURIFromPathAndExplicitDest(Ljava/lang/String;Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatURIFromPathAndDest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 232
    invoke-static {p0, p1}, Lcom/artifex/mupdf/fitz/PDFDocument;->formatURIFromPathAndNamedDest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static native formatURIFromPathAndExplicitDest(Ljava/lang/String;Lcom/artifex/mupdf/fitz/LinkDestination;)Ljava/lang/String;
.end method

.method protected static native formatURIFromPathAndNamedDest(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native newNative()J
.end method


# virtual methods
.method public native abandonOperation()V
.end method

.method public native addCJKFont(Lcom/artifex/mupdf/fitz/Font;IIZ)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native addEmbeddedFile(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Buffer;JJZ)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public addEmbeddedFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Ljava/util/Date;Ljava/util/Date;Z)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 9

    .line 253
    new-instance v3, Lcom/artifex/mupdf/fitz/Buffer;

    invoke-direct {v3}, Lcom/artifex/mupdf/fitz/Buffer;-><init>()V

    .line 254
    invoke-virtual {v3, p3}, Lcom/artifex/mupdf/fitz/Buffer;->writeFromStream(Ljava/io/InputStream;)V

    const-wide/16 v0, -0x1

    if-eqz p4, :cond_0

    .line 255
    invoke-virtual {p4}, Ljava/util/Date;->getTime()J

    move-result-wide p3

    move-wide v4, p3

    goto :goto_0

    :cond_0
    move-wide v4, v0

    :goto_0
    if-eqz p5, :cond_1

    .line 256
    invoke-virtual {p5}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    :cond_1
    move-object v2, p2

    move v8, p6

    move-wide v6, v0

    move-object v0, p0

    move-object v1, p1

    .line 257
    invoke-virtual/range {v0 .. v8}, Lcom/artifex/mupdf/fitz/PDFDocument;->addEmbeddedFile(Ljava/lang/String;Ljava/lang/String;Lcom/artifex/mupdf/fitz/Buffer;JJZ)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public native addFont(Lcom/artifex/mupdf/fitz/Font;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native addImage(Lcom/artifex/mupdf/fitz/Image;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native addObject(Lcom/artifex/mupdf/fitz/PDFObject;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public addPage(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 0

    .line 134
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/PDFDocument;->addPageBuffer(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Buffer;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addPage(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/PDFObject;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 0

    .line 138
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/PDFDocument;->addPageString(Lcom/artifex/mupdf/fitz/Rect;ILcom/artifex/mupdf/fitz/PDFObject;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addRawStream(Lcom/artifex/mupdf/fitz/Buffer;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 115
    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addRawStream(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    const/4 v0, 0x1

    .line 99
    invoke-direct {p0, p1, p2, v0}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addRawStream(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 123
    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamString(Ljava/lang/String;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addRawStream(Ljava/lang/String;Ljava/lang/Object;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    const/4 v0, 0x1

    .line 107
    invoke-direct {p0, p1, p2, v0}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamString(Ljava/lang/String;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public native addSimpleFont(Lcom/artifex/mupdf/fitz/Font;I)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public addStream(Lcom/artifex/mupdf/fitz/Buffer;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 119
    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addStream(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    const/4 v0, 0x0

    .line 103
    invoke-direct {p0, p1, p2, v0}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addStream(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 127
    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamString(Ljava/lang/String;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public addStream(Ljava/lang/String;Ljava/lang/Object;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    const/4 v0, 0x0

    .line 111
    invoke-direct {p0, p1, p2, v0}, Lcom/artifex/mupdf/fitz/PDFDocument;->addStreamString(Ljava/lang/String;Ljava/lang/Object;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public native beginImplicitOperation()V
.end method

.method public native beginOperation(Ljava/lang/String;)V
.end method

.method public native calculate()V
.end method

.method public native canBeSavedIncrementally()Z
.end method

.method public native canRedo()Z
.end method

.method public native canUndo()Z
.end method

.method public native countObjects()I
.end method

.method public native countSignatures()I
.end method

.method public native countUnsavedVersions()I
.end method

.method public native countVersions()I
.end method

.method public native createObject()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native deleteObject(I)V
.end method

.method public deleteObject(Lcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0

    .line 88
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/PDFObject;->asIndirect()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/PDFDocument;->deleteObject(I)V

    return-void
.end method

.method public native deletePage(I)V
.end method

.method public native deletePageLabels(I)V
.end method

.method public native disableJs()V
.end method

.method public native enableJournal()V
.end method

.method public native enableJs()V
.end method

.method public native endOperation()V
.end method

.method protected native finalize()V
.end method

.method public native findPage(I)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native getEmbeddedFileParams(Lcom/artifex/mupdf/fitz/PDFObject;)Lcom/artifex/mupdf/fitz/PDFDocument$PDFEmbeddedFileParams;
.end method

.method public native getLanguage()I
.end method

.method public native getTrailer()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native getVersion()I
.end method

.method public native graftObject(Lcom/artifex/mupdf/fitz/PDFObject;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native graftPage(ILcom/artifex/mupdf/fitz/PDFDocument;I)V
.end method

.method public hasAcroForm()Z
    .locals 2

    .line 188
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFDocument;->getTrailer()Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    const-string v1, "Root"

    invoke-virtual {v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    const-string v1, "AcroForm"

    invoke-virtual {v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    const-string v1, "Fields"

    invoke-virtual {v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/artifex/mupdf/fitz/PDFObject;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public native hasUnsavedChanges()Z
.end method

.method public hasXFAForm()Z
    .locals 2

    .line 192
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFDocument;->getTrailer()Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    const-string v1, "Root"

    invoke-virtual {v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    const-string v1, "AcroForm"

    invoke-virtual {v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    const-string v1, "XFA"

    invoke-virtual {v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/artifex/mupdf/fitz/PDFObject;->isNull()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public native insertPage(ILcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method public native isJsSupported()Z
.end method

.method public isPDF()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public native isRedacted()Z
.end method

.method public native loadEmbeddedFileContents(Lcom/artifex/mupdf/fitz/PDFObject;)Lcom/artifex/mupdf/fitz/Buffer;
.end method

.method public native loadJournal(Ljava/lang/String;)V
.end method

.method public native loadJournalWithStream(Lcom/artifex/mupdf/fitz/SeekableInputStream;)V
.end method

.method protected native nativeSaveWithStream(Lcom/artifex/mupdf/fitz/SeekableInputOutputStream;Ljava/lang/String;)V
.end method

.method public native newArray()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newBoolean(Z)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newByteString([B)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newDictionary()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newIndirect(II)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newInteger(I)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newName(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newNull()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newPDFGraftMap()Lcom/artifex/mupdf/fitz/PDFGraftMap;
.end method

.method public native newReal(F)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native newString(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native rearrangePages([I)V
.end method

.method public native redo()V
.end method

.method public save(Lcom/artifex/mupdf/fitz/SeekableInputOutputStream;Ljava/lang/String;)V
    .locals 0

    .line 158
    invoke-virtual {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFDocument;->nativeSaveWithStream(Lcom/artifex/mupdf/fitz/SeekableInputOutputStream;Ljava/lang/String;)V

    return-void
.end method

.method public native save(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public native saveJournal(Ljava/lang/String;)V
.end method

.method public native saveJournalWithStream(Lcom/artifex/mupdf/fitz/SeekableOutputStream;)V
.end method

.method public native setJsEventListener(Lcom/artifex/mupdf/fitz/PDFDocument$JsEventListener;)V
.end method

.method public native setLanguage(I)V
.end method

.method public native setPageLabels(IILjava/lang/String;I)V
.end method

.method public native undo()V
.end method

.method public native undoRedoPosition()I
.end method

.method public native undoRedoStep(I)Ljava/lang/String;
.end method

.method public native undoRedoSteps()I
.end method

.method public native validateChangeHistory()I
.end method

.method public native verifyEmbeddedFileChecksum(Lcom/artifex/mupdf/fitz/PDFObject;)Z
.end method

.method public native wasLinearized()Z
.end method

.method public native wasPureXFA()Z
.end method

.method public native wasRepaired()Z
.end method
