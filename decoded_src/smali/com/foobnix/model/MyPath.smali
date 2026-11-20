.class public Lcom/foobnix/model/MyPath;
.super Ljava/lang/Object;
.source "MyPath.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/model/MyPath$RelativePath;
    }
.end annotation


# static fields
.field public static final INTERNAL_PREFIX:Ljava/lang/String; = "internal-storage:"

.field public static final INTERNAL_ROOT:Ljava/lang/String;


# instance fields
.field private path:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/foobnix/model/MyPath;->INTERNAL_ROOT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 22
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/foobnix/model/MyPath;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/MyPath;->path:Ljava/lang/String;

    return-void
.end method

.method public static InternalStorate()Lcom/foobnix/model/MyPath;
    .locals 2

    .line 17
    new-instance v0, Lcom/foobnix/model/MyPath;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/foobnix/model/MyPath;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public static getSyncPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_BOOKS:Ljava/io/File;

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static toAbsolute(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    return-object p0

    .line 48
    :cond_0
    const-string v0, "internal-storage:"

    sget-object v1, Lcom/foobnix/model/MyPath;->INTERNAL_ROOT:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toRelative(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    return-object p0

    .line 41
    :cond_0
    sget-object v0, Lcom/foobnix/model/MyPath;->INTERNAL_ROOT:Ljava/lang/String;

    const-string v1, "internal-storage:"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/foobnix/model/MyPath;->path:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/model/MyPath;->toAbsolute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPathRelative()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/foobnix/model/MyPath;->path:Ljava/lang/String;

    return-object v0
.end method
