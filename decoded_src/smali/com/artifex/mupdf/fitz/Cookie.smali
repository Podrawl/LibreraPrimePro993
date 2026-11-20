.class public Lcom/artifex/mupdf/fitz/Cookie;
.super Ljava/lang/Object;
.source "Cookie.java"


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

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-direct {p0}, Lcom/artifex/mupdf/fitz/Cookie;->newNative()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/Cookie;->pointer:J

    return-void
.end method

.method private native newNative()J
.end method


# virtual methods
.method public native abort()V
.end method

.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/Cookie;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public native getErrors()I
.end method

.method public native getIncomplete()Z
.end method

.method public native getProgress()I
.end method

.method public native getProgressMax()I
.end method
