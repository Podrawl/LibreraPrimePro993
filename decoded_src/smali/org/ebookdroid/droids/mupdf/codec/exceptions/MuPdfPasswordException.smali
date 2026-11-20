.class public Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;
.super Ljava/lang/RuntimeException;
.source "MuPdfPasswordException.java"


# static fields
.field private static final serialVersionUID:J = 0x628592b1ae4decfbL


# instance fields
.field private final wrongPasswordEntered:Z


# direct methods
.method protected constructor <init>(ZLjava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 14
    iput-boolean p1, p0, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;->wrongPasswordEntered:Z

    return-void
.end method


# virtual methods
.method public isWrongPasswordEntered()Z
    .locals 1

    .line 18
    iget-boolean v0, p0, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;->wrongPasswordEntered:Z

    return v0
.end method
