.class public Lcom/artifex/mupdf/fitz/Shade;
.super Ljava/lang/Object;
.source "Shade.java"


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/Shade;->pointer:J

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Shade;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method
