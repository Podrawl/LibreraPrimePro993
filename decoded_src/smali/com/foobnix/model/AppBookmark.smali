.class public Lcom/foobnix/model/AppBookmark;
.super Ljava/lang/Object;
.source "AppBookmark.java"

# interfaces
.implements Lcom/foobnix/model/MyPath$RelativePath;


# instance fields
.field public transient file:Ljava/io/File;

.field public isF:Z

.field public p:F

.field public path:Ljava/lang/String;

.field public t:J

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/foobnix/model/AppBookmark;->isF:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/foobnix/model/AppBookmark;->isF:Z

    .line 23
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    .line 25
    iput p3, p0, Lcom/foobnix/model/AppBookmark;->p:F

    .line 26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/foobnix/model/AppBookmark;->t:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 62
    check-cast p1, Lcom/foobnix/model/AppBookmark;

    .line 63
    iget-wide v0, p1, Lcom/foobnix/model/AppBookmark;->t:J

    iget-wide v2, p0, Lcom/foobnix/model/AppBookmark;->t:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getPage(I)I
    .locals 2

    .line 31
    iget v0, p0, Lcom/foobnix/model/AppBookmark;->p:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MyMath getPage"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 32
    iget v0, p0, Lcom/foobnix/model/AppBookmark;->p:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/model/MyPath;->toAbsolute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPercent()F
    .locals 1

    .line 48
    iget v0, p0, Lcom/foobnix/model/AppBookmark;->p:F

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lcom/foobnix/model/AppBookmark;->t:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBookmark;->p:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-static {p1}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    return-void
.end method
