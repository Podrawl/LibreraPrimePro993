.class public abstract Lcom/artifex/mupdf/fitz/PKCS7Verifier;
.super Ljava/lang/Object;
.source "PKCS7Verifier.java"


# static fields
.field public static final PKCS7VerifierDigestFailure:I = 0x3

.field public static final PKCS7VerifierNoCertificate:I = 0x2

.field public static final PKCS7VerifierNoSignature:I = 0x1

.field public static final PKCS7VerifierNotTrusted:I = 0x6

.field public static final PKCS7VerifierOK:I = 0x0

.field public static final PKCS7VerifierSelfSigned:I = 0x4

.field public static final PKCS7VerifierSelfSignedInChain:I = 0x5

.field public static final PKCS7VerifierUnknown:I = -0x1


# instance fields
.field private pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 31
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    .line 45
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-direct {p0, p0}, Lcom/artifex/mupdf/fitz/PKCS7Verifier;->newNative(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/artifex/mupdf/fitz/PKCS7Verifier;->pointer:J

    return-void
.end method

.method private native newNative(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)J
.end method


# virtual methods
.method public abstract checkCertificate([B)I
.end method

.method public abstract checkDigest(Lcom/artifex/mupdf/fitz/FitzInputStream;[B)I
.end method

.method public destroy()V
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PKCS7Verifier;->finalize()V

    return-void
.end method

.method protected native finalize()V
.end method
