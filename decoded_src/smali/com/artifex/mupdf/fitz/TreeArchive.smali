.class public Lcom/artifex/mupdf/fitz/TreeArchive;
.super Lcom/artifex/mupdf/fitz/Archive;
.source "TreeArchive.java"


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
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/Archive;-><init>(J)V

    return-void
.end method


# virtual methods
.method public native add(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Buffer;)V
.end method
