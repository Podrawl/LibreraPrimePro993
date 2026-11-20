.class public abstract Lcom/artifex/mupdf/fitz/PKCS7Signer;
.super Ljava/lang/Object;
.source "PKCS7Signer.java"


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-direct {p0, p0}, Lcom/artifex/mupdf/fitz/PKCS7Signer;->newNative(Lcom/artifex/mupdf/fitz/PKCS7Signer;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/PKCS7Signer;->pointer:J

    return-void
.end method

.method private native newNative(Lcom/artifex/mupdf/fitz/PKCS7Signer;)J
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PKCS7Signer;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method

.method public abstract maxDigest()I
.end method

.method public abstract name()Lcom/artifex/mupdf/fitz/PKCS7DistinguishedName;
.end method

.method public abstract sign(Lcom/artifex/mupdf/fitz/FitzInputStream;)[B
.end method
