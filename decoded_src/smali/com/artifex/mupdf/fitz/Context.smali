.class public Lcom/artifex/mupdf/fitz/Context;
.super Ljava/lang/Object;
.source "Context.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/Context$Log;,
        Lcom/artifex/mupdf/fitz/Context$Version;
    }
.end annotation


# static fields
.field private static inited:Z = false

.field private static final lock:Ljava/lang/Object;

.field private static log:Lcom/artifex/mupdf/fitz/Context$Log;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 95
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/artifex/mupdf/fitz/Context;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native disableICC()V
.end method

.method public static native emptyStore()V
.end method

.method public static native enableICC()V
.end method

.method public static native getVersion()Lcom/artifex/mupdf/fitz/Context$Version;
.end method

.method public static init()V
    .locals 2

    .line 45
    sget-boolean v0, Lcom/artifex/mupdf/fitz/Context;->inited:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 46
    sput-boolean v0, Lcom/artifex/mupdf/fitz/Context;->inited:Z

    .line 48
    :try_start_0
    const-string v0, "mupdf_java"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 51
    :catch_0
    :try_start_1
    const-string v0, "mupdf_java64"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 53
    :catch_1
    const-string v0, "mupdf_java32"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 56
    :goto_0
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->initNative()I

    move-result v0

    if-ltz v0, :cond_0

    goto :goto_1

    .line 57
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "cannot initialize mupdf library"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    return-void
.end method

.method private static native initNative()I
.end method

.method public static native setAntiAliasLevel(I)V
.end method

.method public static setLog(Lcom/artifex/mupdf/fitz/Context$Log;)V
    .locals 1

    .line 83
    sget-object v0, Lcom/artifex/mupdf/fitz/Context;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_0
    sput-object p0, Lcom/artifex/mupdf/fitz/Context;->log:Lcom/artifex/mupdf/fitz/Context$Log;

    .line 85
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static native setUserCSS(Ljava/lang/String;)V
.end method

.method public static native shrinkStore(I)Z
.end method

.method public static native test()I
.end method

.method public static native useDocumentCSS(Z)V
.end method
