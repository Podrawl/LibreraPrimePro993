.class public Lcom/foobnix/model/TagData$Tag;
.super Ljava/lang/Object;
.source "TagData.java"

# interfaces
.implements Lcom/foobnix/model/MyPath$RelativePath;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/model/TagData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Tag"
.end annotation


# instance fields
.field public path:Ljava/lang/String;

.field public tags:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/TagData$Tag;->path:Ljava/lang/String;

    .line 132
    iput-object p2, p0, Lcom/foobnix/model/TagData$Tag;->tags:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/foobnix/model/TagData$Tag;->path:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/model/MyPath;->toAbsolute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 140
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/TagData$Tag;->path:Ljava/lang/String;

    return-void
.end method
