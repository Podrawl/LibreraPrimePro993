.class public Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfWrongPasswordEnteredException;
.super Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;
.source "MuPdfWrongPasswordEnteredException.java"


# static fields
.field private static final serialVersionUID:J = 0x70be644d98e01e02L


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    .line 11
    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;-><init>(ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 19
    invoke-direct {p0, v0, p1}, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;-><init>(ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    const/4 p2, 0x1

    .line 15
    invoke-direct {p0, p2, p1}, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;-><init>(ZLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 23
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;-><init>(ZLjava/lang/String;)V

    return-void
.end method
