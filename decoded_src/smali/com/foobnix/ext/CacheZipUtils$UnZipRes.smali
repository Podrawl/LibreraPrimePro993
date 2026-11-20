.class public Lcom/foobnix/ext/CacheZipUtils$UnZipRes;
.super Ljava/lang/Object;
.source "CacheZipUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ext/CacheZipUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnZipRes"
.end annotation


# instance fields
.field public entryName:Ljava/lang/String;

.field public originalPath:Ljava/lang/String;

.field public unZipPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 502
    iput-object p1, p0, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->originalPath:Ljava/lang/String;

    .line 503
    iput-object p2, p0, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->unZipPath:Ljava/lang/String;

    .line 504
    iput-object p3, p0, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->entryName:Ljava/lang/String;

    return-void
.end method
