.class public Lcom/artifex/mupdf/fitz/Archive;
.super Ljava/lang/Object;
.source "Archive.java"


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-direct {p0}, Lcom/artifex/mupdf/fitz/Archive;->newNativeMultiArchive()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/Archive;->pointer:J

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Archive;->pointer:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/Archive;->newNativeArchive(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/Archive;->pointer:J

    return-void
.end method

.method private native newNativeArchive(Ljava/lang/String;)J
.end method

.method private native newNativeMultiArchive()J
.end method


# virtual methods
.method public native countEntries()I
.end method

.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Archive;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native getFormat()Ljava/lang/String;
.end method

.method public native hasEntry(Ljava/lang/String;)Z
.end method

.method public native listEntries()Ljava/lang/String;
.end method

.method public native readEntry(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Buffer;
.end method
