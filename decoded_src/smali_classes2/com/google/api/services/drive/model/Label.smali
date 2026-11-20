.class public final Lcom/google/api/services/drive/model/Label;
.super Lcom/google/api/client/json/GenericJson;
.source "Label.java"


# instance fields
.field private fields:Ljava/util/Map;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/api/services/drive/model/LabelField;",
            ">;"
        }
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private revisionId:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Lcom/google/api/client/json/GenericJson;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/google/api/services/drive/model/Label;->clone()Lcom/google/api/services/drive/model/Label;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/google/api/client/util/GenericData;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/google/api/services/drive/model/Label;->clone()Lcom/google/api/services/drive/model/Label;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/google/api/services/drive/model/Label;
    .locals 1

    .line 135
    invoke-super {p0}, Lcom/google/api/client/json/GenericJson;->clone()Lcom/google/api/client/json/GenericJson;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/model/Label;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Lcom/google/api/services/drive/model/Label;->clone()Lcom/google/api/services/drive/model/Label;

    move-result-object v0

    return-object v0
.end method

.method public getFields()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/api/services/drive/model/LabelField;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/google/api/services/drive/model/Label;->fields:Ljava/util/Map;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/google/api/services/drive/model/Label;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/google/api/services/drive/model/Label;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getRevisionId()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/google/api/services/drive/model/Label;->revisionId:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/json/GenericJson;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/model/Label;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/model/Label;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/util/GenericData;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/model/Label;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/model/Label;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/model/Label;
    .locals 0

    .line 130
    invoke-super {p0, p1, p2}, Lcom/google/api/client/json/GenericJson;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/json/GenericJson;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/model/Label;

    return-object p1
.end method

.method public setFields(Ljava/util/Map;)Lcom/google/api/services/drive/model/Label;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/api/services/drive/model/LabelField;",
            ">;)",
            "Lcom/google/api/services/drive/model/Label;"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/google/api/services/drive/model/Label;->fields:Ljava/util/Map;

    return-object p0
.end method

.method public setId(Ljava/lang/String;)Lcom/google/api/services/drive/model/Label;
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/google/api/services/drive/model/Label;->id:Ljava/lang/String;

    return-object p0
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/Label;
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/google/api/services/drive/model/Label;->kind:Ljava/lang/String;

    return-object p0
.end method

.method public setRevisionId(Ljava/lang/String;)Lcom/google/api/services/drive/model/Label;
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/google/api/services/drive/model/Label;->revisionId:Ljava/lang/String;

    return-object p0
.end method
