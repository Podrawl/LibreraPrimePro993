.class public Lcom/foobnix/model/SimpleMeta;
.super Ljava/lang/Object;
.source "SimpleMeta.java"

# interfaces
.implements Lcom/foobnix/model/MyPath$RelativePath;


# static fields
.field public static JSON_NAME:Ljava/lang/String; = "name"

.field public static JSON_PATH:Ljava/lang/String; = "path"

.field public static JSON_TIME:Ljava/lang/String; = "time"


# instance fields
.field public transient file:Ljava/io/File;

.field public name:Ljava/lang/String;

.field public path:Ljava/lang/String;

.field public time:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;J)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    .line 25
    iput-wide p2, p0, Lcom/foobnix/model/SimpleMeta;->time:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    .line 31
    iput-wide p3, p0, Lcom/foobnix/model/SimpleMeta;->time:J

    return-void
.end method

.method public static SyncSimpleMeta(Lcom/foobnix/model/SimpleMeta;)Lcom/foobnix/model/SimpleMeta;
    .locals 4

    .line 40
    new-instance v0, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual {p0}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/model/MyPath;->getSyncPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-direct {v0, v1, v2, v3}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    return-object v0
.end method

.method public static SyncSimpleMeta(Ljava/lang/String;)Lcom/foobnix/model/SimpleMeta;
    .locals 3

    .line 44
    new-instance v0, Lcom/foobnix/model/SimpleMeta;

    invoke-static {p0}, Lcom/foobnix/model/MyPath;->getSyncPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v1, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 63
    :cond_0
    check-cast p1, Lcom/foobnix/model/SimpleMeta;

    iget-object p1, p1, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    .line 64
    iget-object v0, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    .line 65
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/model/MyPath;->toAbsolute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SimpleMeta:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/foobnix/model/SimpleMeta;->time:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
