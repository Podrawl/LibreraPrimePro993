.class public final Lcom/google/api/services/drive/model/ModifyLabelsRequest;
.super Lcom/google/api/client/json/GenericJson;
.source "ModifyLabelsRequest.java"


# instance fields
.field private kind:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private labelModifications:Ljava/util/List;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/api/services/drive/model/LabelModification;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const-class v0, Lcom/google/api/services/drive/model/LabelModification;

    invoke-static {v0}, Lcom/google/api/client/util/Data;->nullOf(Ljava/lang/Class;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/google/api/client/json/GenericJson;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Lcom/google/api/client/json/GenericJson;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->clone()Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/google/api/client/util/GenericData;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->clone()Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/google/api/services/drive/model/ModifyLabelsRequest;
    .locals 1

    .line 94
    invoke-super {p0}, Lcom/google/api/client/json/GenericJson;->clone()Lcom/google/api/client/json/GenericJson;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 30
    invoke-virtual {p0}, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->clone()Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    move-result-object v0

    return-object v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getLabelModifications()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/api/services/drive/model/LabelModification;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->labelModifications:Ljava/util/List;

    return-object v0
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/json/GenericJson;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/util/GenericData;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/model/ModifyLabelsRequest;
    .locals 0

    .line 89
    invoke-super {p0, p1, p2}, Lcom/google/api/client/json/GenericJson;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/json/GenericJson;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/model/ModifyLabelsRequest;

    return-object p1
.end method

.method public setKind(Ljava/lang/String;)Lcom/google/api/services/drive/model/ModifyLabelsRequest;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->kind:Ljava/lang/String;

    return-object p0
.end method

.method public setLabelModifications(Ljava/util/List;)Lcom/google/api/services/drive/model/ModifyLabelsRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/api/services/drive/model/LabelModification;",
            ">;)",
            "Lcom/google/api/services/drive/model/ModifyLabelsRequest;"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/google/api/services/drive/model/ModifyLabelsRequest;->labelModifications:Ljava/util/List;

    return-object p0
.end method
