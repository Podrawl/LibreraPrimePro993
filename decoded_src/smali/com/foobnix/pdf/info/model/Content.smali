.class public Lcom/foobnix/pdf/info/model/Content;
.super Ljava/lang/Object;
.source "Content.java"


# instance fields
.field private description:Ljava/lang/String;

.field private height:I

.field private impressions:I

.field private isEditorsPick:Z

.field private isExplicit:Z

.field private isPreview:Z

.field private ownerDisplayName:Ljava/lang/String;

.field private ownerUsername:Ljava/lang/String;

.field private pageCount:I

.field private publicationId:Ljava/lang/String;

.field private publicationName:Ljava/lang/String;

.field private revisionId:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>(Lorg/librera/LinkedJSONObject;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "publicationId"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->publicationId:Ljava/lang/String;

    .line 24
    const-string v0, "revisionId"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->revisionId:Ljava/lang/String;

    .line 25
    const-string v0, "publicationName"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->publicationName:Ljava/lang/String;

    .line 26
    const-string v0, "pageCount"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/model/Content;->pageCount:I

    .line 27
    const-string v0, "title"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->title:Ljava/lang/String;

    .line 28
    const-string v0, "ownerUsername"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->ownerUsername:Ljava/lang/String;

    .line 30
    const-string v0, "isExplicit"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 31
    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/Content;->isExplicit:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 33
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/Content;->isExplicit:Z

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 110
    iget v0, p0, Lcom/foobnix/pdf/info/model/Content;->height:I

    return v0
.end method

.method public getImpressions()I
    .locals 1

    .line 134
    iget v0, p0, Lcom/foobnix/pdf/info/model/Content;->impressions:I

    return v0
.end method

.method public getOwnerDisplayName()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->ownerDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public getOwnerUsername()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->ownerUsername:Ljava/lang/String;

    return-object v0
.end method

.method public getPageCount()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/foobnix/pdf/info/model/Content;->pageCount:I

    return v0
.end method

.method public getPublicationId()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->publicationId:Ljava/lang/String;

    return-object v0
.end method

.method public getPublicationName()Ljava/lang/String;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->publicationName:Ljava/lang/String;

    return-object v0
.end method

.method public getRevisionId()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->revisionId:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/Content;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 118
    iget v0, p0, Lcom/foobnix/pdf/info/model/Content;->width:I

    return v0
.end method

.method public isEditorsPick()Z
    .locals 1

    .line 46
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/model/Content;->isEditorsPick:Z

    return v0
.end method

.method public isExplicit()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/model/Content;->isExplicit:Z

    return v0
.end method

.method public isPreview()Z
    .locals 1

    .line 102
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/model/Content;->isPreview:Z

    return v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->description:Ljava/lang/String;

    return-void
.end method

.method public setEditorsPick(Z)V
    .locals 0

    .line 50
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/Content;->isEditorsPick:Z

    return-void
.end method

.method public setExplicit(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/Content;->isExplicit:Z

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 114
    iput p1, p0, Lcom/foobnix/pdf/info/model/Content;->height:I

    return-void
.end method

.method public setImpressions(I)V
    .locals 0

    .line 138
    iput p1, p0, Lcom/foobnix/pdf/info/model/Content;->impressions:I

    return-void
.end method

.method public setOwnerDisplayName(Ljava/lang/String;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->ownerDisplayName:Ljava/lang/String;

    return-void
.end method

.method public setOwnerUsername(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->ownerUsername:Ljava/lang/String;

    return-void
.end method

.method public setPageCount(I)V
    .locals 0

    .line 74
    iput p1, p0, Lcom/foobnix/pdf/info/model/Content;->pageCount:I

    return-void
.end method

.method public setPreview(Z)V
    .locals 0

    .line 106
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/model/Content;->isPreview:Z

    return-void
.end method

.method public setPublicationId(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->publicationId:Ljava/lang/String;

    return-void
.end method

.method public setPublicationName(Ljava/lang/String;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->publicationName:Ljava/lang/String;

    return-void
.end method

.method public setRevisionId(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->revisionId:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/Content;->title:Ljava/lang/String;

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 122
    iput p1, p0, Lcom/foobnix/pdf/info/model/Content;->width:I

    return-void
.end method
