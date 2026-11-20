.class public final enum Lcom/foobnix/ext/CacheZipUtils$CacheDir;
.super Ljava/lang/Enum;
.source "CacheZipUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ext/CacheZipUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CacheDir"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/foobnix/ext/CacheZipUtils$CacheDir;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/foobnix/ext/CacheZipUtils$CacheDir;

.field public static final enum ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

.field public static final enum ZipService:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

.field public static parent:Ljava/io/File;


# instance fields
.field private final type:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/foobnix/ext/CacheZipUtils$CacheDir;
    .locals 2

    .line 450
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    sget-object v1, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipService:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    filled-new-array {v0, v1}, [Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 451
    new-instance v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    const-string v1, "ZipApp"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    .line 452
    new-instance v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    const-string v1, "ZipService"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipService:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    .line 450
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->$values()[Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    move-result-object v0

    sput-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->$VALUES:[Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 457
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 458
    iput-object p3, p0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->type:Ljava/lang/String;

    return-void
.end method

.method public static createCacheDirs()V
    .locals 6

    .line 462
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->values()[Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 463
    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->parent:Ljava/io/File;

    invoke-virtual {v3}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 464
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 465
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/foobnix/ext/CacheZipUtils$CacheDir;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 450
    const-class v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    return-object p0
.end method

.method public static values()[Lcom/foobnix/ext/CacheZipUtils$CacheDir;
    .locals 1

    .line 450
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->$VALUES:[Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-virtual {v0}, [Lcom/foobnix/ext/CacheZipUtils$CacheDir;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    return-object v0
.end method


# virtual methods
.method public getDir()Ljava/io/File;
    .locals 3

    .line 483
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->parent:Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->type:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 471
    iget-object v0, p0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->type:Ljava/lang/String;

    return-object v0
.end method

.method public removeCacheContent()V
    .locals 2

    .line 476
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->getDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 478
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
