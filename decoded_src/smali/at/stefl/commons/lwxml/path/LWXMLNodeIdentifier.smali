.class public Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;
.super Ljava/lang/Object;
.source "LWXMLNodeIdentifier.java"


# instance fields
.field private final elementName:Ljava/lang/String;

.field private final index:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 9
    invoke-direct {p0, p1, v0}, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_2

    .line 15
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    if-ltz p2, :cond_0

    .line 20
    iput-object p1, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->elementName:Ljava/lang/String;

    .line 21
    iput p2, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    return-void

    .line 17
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "index cannot be less than 0"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 15
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "elementName cannot be empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 13
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "elementName cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 44
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    if-nez v2, :cond_2

    return v0

    .line 45
    :cond_2
    check-cast p1, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;

    .line 47
    iget-object v2, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->elementName:Ljava/lang/String;

    iget-object v3, p1, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->elementName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget v2, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    iget p1, p1, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    if-ne v2, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getElementName()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->elementName:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 60
    iget v0, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 52
    iget-object v0, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->elementName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget v1, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    iget-object v1, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->elementName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    iget v1, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    if-eqz v1, :cond_0

    .line 31
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    iget v1, p0, Lat/stefl/commons/lwxml/path/LWXMLNodeIdentifier;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
