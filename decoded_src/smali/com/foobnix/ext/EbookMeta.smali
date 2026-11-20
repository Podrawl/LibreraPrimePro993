.class public Lcom/foobnix/ext/EbookMeta;
.super Ljava/lang/Object;
.source "EbookMeta.java"


# instance fields
.field private annotation:Ljava/lang/String;

.field private author:Ljava/lang/String;

.field public coverImage:[B

.field private genre:Ljava/lang/String;

.field private isbn:Ljava/lang/String;

.field private keywords:Ljava/lang/String;

.field private lang:Ljava/lang/String;

.field private pagesCount:I

.field private publisher:Ljava/lang/String;

.field private sIndex:Ljava/lang/Integer;

.field private sequence:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private unzipPath:Ljava/lang/String;

.field private year:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/foobnix/ext/EbookMeta;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p0, p1}, Lcom/foobnix/ext/EbookMeta;->updateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->title:Ljava/lang/String;

    .line 33
    invoke-virtual {p0, p2}, Lcom/foobnix/ext/EbookMeta;->updateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->author:Ljava/lang/String;

    .line 34
    invoke-virtual {p0, p3}, Lcom/foobnix/ext/EbookMeta;->updateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->sequence:Ljava/lang/String;

    .line 35
    invoke-virtual {p0, p4}, Lcom/foobnix/ext/EbookMeta;->updateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->genre:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-virtual {p0, p1}, Lcom/foobnix/ext/EbookMeta;->updateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->title:Ljava/lang/String;

    .line 23
    invoke-virtual {p0, p2}, Lcom/foobnix/ext/EbookMeta;->updateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->author:Ljava/lang/String;

    .line 24
    iput-object p3, p0, Lcom/foobnix/ext/EbookMeta;->coverImage:[B

    return-void
.end method

.method public static Empty()Lcom/foobnix/ext/EbookMeta;
    .locals 2

    .line 41
    new-instance v0, Lcom/foobnix/ext/EbookMeta;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lcom/foobnix/ext/EbookMeta;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    return-object v0
.end method


# virtual methods
.method public getAnnotation()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->annotation:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthor()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getCoverImage()[B
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->coverImage:[B

    return-object v0
.end method

.method public getGenre()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->genre:Ljava/lang/String;

    return-object v0
.end method

.method public getIsbn()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->isbn:Ljava/lang/String;

    return-object v0
.end method

.method public getKeywords()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->keywords:Ljava/lang/String;

    return-object v0
.end method

.method public getLang()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->lang:Ljava/lang/String;

    return-object v0
.end method

.method public getPagesCount()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/foobnix/ext/EbookMeta;->pagesCount:I

    return v0
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->publisher:Ljava/lang/String;

    return-object v0
.end method

.method public getSequence()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->sequence:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUnzipPath()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->unzipPath:Ljava/lang/String;

    return-object v0
.end method

.method public getYear()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->year:Ljava/lang/String;

    return-object v0
.end method

.method public getsIndex()Ljava/lang/Integer;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/foobnix/ext/EbookMeta;->sIndex:Ljava/lang/Integer;

    return-object v0
.end method

.method public setAnnotation(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->annotation:Ljava/lang/String;

    return-void
.end method

.method public setAuthor(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->author:Ljava/lang/String;

    return-void
.end method

.method public setCoverImage([B)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->coverImage:[B

    return-void
.end method

.method public setGenre(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->genre:Ljava/lang/String;

    return-void
.end method

.method public setIsbn(Ljava/lang/String;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->isbn:Ljava/lang/String;

    return-void
.end method

.method public setKeywords(Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->keywords:Ljava/lang/String;

    return-void
.end method

.method public setLang(Ljava/lang/String;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->lang:Ljava/lang/String;

    return-void
.end method

.method public setPagesCount(I)V
    .locals 0

    .line 128
    iput p1, p0, Lcom/foobnix/ext/EbookMeta;->pagesCount:I

    return-void
.end method

.method public setPublisher(Ljava/lang/String;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->publisher:Ljava/lang/String;

    return-void
.end method

.method public setSequence(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->sequence:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->title:Ljava/lang/String;

    return-void
.end method

.method public setUnzipPath(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->unzipPath:Ljava/lang/String;

    return-void
.end method

.method public setYear(Ljava/lang/String;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->year:Ljava/lang/String;

    return-void
.end method

.method public setsIndex(Ljava/lang/Integer;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/foobnix/ext/EbookMeta;->sIndex:Ljava/lang/Integer;

    return-void
.end method

.method public updateString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    .line 46
    const-string p1, ""

    return-object p1

    .line 48
    :cond_0
    const-string v0, "  "

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
