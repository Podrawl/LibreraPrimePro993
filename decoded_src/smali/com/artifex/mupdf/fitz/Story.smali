.class public Lcom/artifex/mupdf/fitz/Story;
.super Ljava/lang/Object;
.source "Story.java"


# static fields
.field public static final ALL_FITTED:I = 0x0

.field public static final FLAGS_NO_OVERFLOW:I = 0x1

.field public static final OVERFLOW_WIDTH:I = 0x2


# instance fields
.field protected pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 1

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/Story;-><init>(Ljava/lang/String;Ljava/lang/String;FLcom/artifex/mupdf/fitz/Archive;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;FLcom/artifex/mupdf/fitz/Archive;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-static {p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/Story;->newStory([B[BFLcom/artifex/mupdf/fitz/Archive;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Story;->pointer:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[BF)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/Story;-><init>(Ljava/lang/String;[BFLcom/artifex/mupdf/fitz/Archive;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[BFLcom/artifex/mupdf/fitz/Archive;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/Story;->newStory([B[BFLcom/artifex/mupdf/fitz/Archive;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Story;->pointer:J

    return-void
.end method

.method public constructor <init>([BLjava/lang/String;F)V
    .locals 1

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/Story;-><init>([BLjava/lang/String;FLcom/artifex/mupdf/fitz/Archive;)V

    return-void
.end method

.method public constructor <init>([BLjava/lang/String;FLcom/artifex/mupdf/fitz/Archive;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-static {p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/Story;->newStory([B[BFLcom/artifex/mupdf/fitz/Archive;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Story;->pointer:J

    return-void
.end method

.method public constructor <init>([B[BF)V
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/artifex/mupdf/fitz/Story;-><init>([B[BFLcom/artifex/mupdf/fitz/Archive;)V

    return-void
.end method

.method public constructor <init>([B[BFLcom/artifex/mupdf/fitz/Archive;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    invoke-static {p1, p2, p3, p4}, Lcom/artifex/mupdf/fitz/Story;->newStory([B[BFLcom/artifex/mupdf/fitz/Archive;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Story;->pointer:J

    return-void
.end method

.method private static native newStory([B[BFLcom/artifex/mupdf/fitz/Archive;)J
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Story;->finalize()V

    return-void
.end method

.method public native document()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native draw(Lcom/artifex/mupdf/fitz/Device;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method protected native finalize()V
.end method

.method public native place(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/Rect;I)I
.end method

.method public place(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/Rect;)Z
    .locals 1

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, p1, p2, v0}, Lcom/artifex/mupdf/fitz/Story;->place(Lcom/artifex/mupdf/fitz/Rect;Lcom/artifex/mupdf/fitz/Rect;I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method
