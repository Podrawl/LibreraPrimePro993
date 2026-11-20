.class public Lcom/foobnix/pdf/info/model/Doc;
.super Ljava/lang/Object;
.source "Doc.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private description:Ljava/lang/String;

.field private docname:Ljava/lang/String;

.field private documentId:Ljava/lang/String;

.field private isExplicit:Z

.field private pagecount:I

.field private photo:Ljava/lang/String;

.field private rating:D

.field private title:Ljava/lang/String;

.field private username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/librera/LinkedJSONObject;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string v0, "docname"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->docname:Ljava/lang/String;

    .line 36
    const-string v0, "username"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->username:Ljava/lang/String;

    .line 37
    const-string v0, "documentId"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    .line 38
    const-string v0, "photo"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->photo:Ljava/lang/String;

    .line 40
    const-string v0, "title"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->title:Ljava/lang/String;

    .line 41
    const-string v0, "description"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->description:Ljava/lang/String;

    .line 42
    const-string v0, "pagecount"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/model/Doc;->pagecount:I

    .line 44
    const-string v0, "rating"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/pdf/info/model/Doc;->rating:D

    return-void
.end method

.method public static BUILD(Lcom/foobnix/pdf/info/model/Content;)Lcom/foobnix/pdf/info/model/Doc;
    .locals 3

    .line 21
    new-instance v0, Lcom/foobnix/pdf/info/model/Doc;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/model/Doc;-><init>()V

    .line 22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->getRevisionId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->getPublicationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    .line 23
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->getPublicationName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/model/Doc;->docname:Ljava/lang/String;

    .line 24
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/model/Doc;->title:Ljava/lang/String;

    .line 25
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->getPageCount()I

    move-result v1

    iput v1, v0, Lcom/foobnix/pdf/info/model/Doc;->pagecount:I

    .line 26
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->getOwnerUsername()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/model/Doc;->username:Ljava/lang/String;

    .line 27
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/Content;->isExplicit()Z

    move-result p0

    iput-boolean p0, v0, Lcom/foobnix/pdf/info/model/Doc;->isExplicit:Z

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 61
    instance-of v0, p1, Lcom/foobnix/pdf/info/model/Doc;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    check-cast p1, Lcom/foobnix/pdf/info/model/Doc;

    iget-object p1, p1, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getDocname()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->docname:Ljava/lang/String;

    return-object v0
.end method

.method public getDocumentId()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    return-object v0
.end method

.method public getPagecount()I
    .locals 1

    .line 81
    iget v0, p0, Lcom/foobnix/pdf/info/model/Doc;->pagecount:I

    return v0
.end method

.method public getPhoto()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->photo:Ljava/lang/String;

    return-object v0
.end method

.method public getRating()D
    .locals 2

    .line 121
    iget-wide v0, p0, Lcom/foobnix/pdf/info/model/Doc;->rating:D

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Doc;->username:Ljava/lang/String;

    return-object v0
.end method

.method public isExplicit()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/model/Doc;->isExplicit:Z

    return v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Doc;->description:Ljava/lang/String;

    return-void
.end method

.method public setDocname(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Doc;->docname:Ljava/lang/String;

    return-void
.end method

.method public setDocumentId(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    return-void
.end method

.method public setPagecount(I)V
    .locals 0

    .line 85
    iput p1, p0, Lcom/foobnix/pdf/info/model/Doc;->pagecount:I

    return-void
.end method

.method public setPhoto(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Doc;->photo:Ljava/lang/String;

    return-void
.end method

.method public setRating(D)V
    .locals 0

    .line 125
    iput-wide p1, p0, Lcom/foobnix/pdf/info/model/Doc;->rating:D

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Doc;->title:Ljava/lang/String;

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Doc;->username:Ljava/lang/String;

    return-void
.end method

.method public toJSON()Lorg/librera/LinkedJSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 48
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 49
    const-string v1, "docname"

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/Doc;->docname:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 50
    const-string v1, "username"

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/Doc;->username:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 51
    const-string v1, "documentId"

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/Doc;->documentId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 52
    const-string v1, "photo"

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/Doc;->photo:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 53
    const-string v1, "title"

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/Doc;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 54
    const-string v1, "description"

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/Doc;->description:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 55
    const-string v1, "pagecount"

    iget v2, p0, Lcom/foobnix/pdf/info/model/Doc;->pagecount:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    return-object v0
.end method
