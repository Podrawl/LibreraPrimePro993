.class public Lorg/ebookdroid/core/PageIndex;
.super Ljava/lang/Object;
.source "PageIndex.java"


# static fields
.field public static final FIRST:Lorg/ebookdroid/core/PageIndex;

.field public static final NULL:Lorg/ebookdroid/core/PageIndex;


# instance fields
.field public docIndex:I

.field public viewIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lorg/ebookdroid/core/PageIndex;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    sput-object v0, Lorg/ebookdroid/core/PageIndex;->NULL:Lorg/ebookdroid/core/PageIndex;

    .line 13
    new-instance v0, Lorg/ebookdroid/core/PageIndex;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    sput-object v0, Lorg/ebookdroid/core/PageIndex;->FIRST:Lorg/ebookdroid/core/PageIndex;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    .line 20
    iput p2, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    return-void
.end method

.method public constructor <init>(Lorg/librera/LinkedJSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-string v0, "docIndex"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    .line 25
    const-string v0, "viewIndex"

    invoke-virtual {p1, v0}, Lorg/librera/LinkedJSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 76
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 79
    :cond_2
    check-cast p1, Lorg/ebookdroid/core/PageIndex;

    .line 80
    iget v2, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    iget v3, p1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    if-eq v2, v3, :cond_3

    return v1

    .line 83
    :cond_3
    iget v2, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    if-eq v2, p1, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public getActualPage(Lorg/ebookdroid/core/models/DocumentModel;Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/core/Page;
    .locals 4

    .line 38
    iget-boolean p2, p2, Lcom/foobnix/model/AppBook;->sp:Z

    if-nez p2, :cond_0

    .line 39
    iget p2, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {p1, p2}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object p1

    return-object p1

    .line 44
    :cond_0
    iget p2, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    iget v0, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    if-eq p2, v0, :cond_1

    .line 45
    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object p1

    return-object p1

    .line 50
    :cond_1
    invoke-virtual {p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object p1

    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_3

    aget-object v1, p1, v0

    .line 51
    iget-object v2, v1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v2, v2, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    iget v3, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    if-ne v2, v3, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public hashCode()I
    .locals 2

    .line 63
    iget v0, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 64
    iget v1, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toJSON()Lorg/librera/LinkedJSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 29
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 30
    const-string v1, "docIndex"

    iget v2, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 31
    const-string v1, "viewIndex"

    iget v2, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
