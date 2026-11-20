.class public Lcom/google/api/services/drive/Drive$Files$Copy;
.super Lcom/google/api/services/drive/DriveRequest;
.source "Drive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/services/drive/Drive$Files;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Copy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/api/services/drive/DriveRequest<",
        "Lcom/google/api/services/drive/model/File;",
        ">;"
    }
.end annotation


# static fields
.field private static final REST_PATH:Ljava/lang/String; = "files/{fileId}/copy"


# instance fields
.field private enforceSingleParent:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private fileId:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private ignoreDefaultVisibility:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private includeLabels:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private includePermissionsForView:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private keepRevisionForever:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private ocrLanguage:Ljava/lang/String;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private supportsAllDrives:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field private supportsTeamDrives:Ljava/lang/Boolean;
    .annotation runtime Lcom/google/api/client/util/Key;
    .end annotation
.end field

.field final synthetic this$1:Lcom/google/api/services/drive/Drive$Files;


# direct methods
.method protected constructor <init>(Lcom/google/api/services/drive/Drive$Files;Ljava/lang/String;Lcom/google/api/services/drive/model/File;)V
    .locals 6

    .line 3541
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->this$1:Lcom/google/api/services/drive/Drive$Files;

    .line 3542
    iget-object v1, p1, Lcom/google/api/services/drive/Drive$Files;->this$0:Lcom/google/api/services/drive/Drive;

    const-string v3, "files/{fileId}/copy"

    const-class v5, Lcom/google/api/services/drive/model/File;

    const-string v2, "POST"

    move-object v0, p0

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/google/api/services/drive/DriveRequest;-><init>(Lcom/google/api/services/drive/Drive;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 3543
    const-string p1, "Required parameter fileId must be specified."

    invoke-static {p2, p1}, Lcom/google/api/client/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v0, Lcom/google/api/services/drive/Drive$Files$Copy;->fileId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEnforceSingleParent()Ljava/lang/Boolean;
    .locals 1

    .line 3608
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->enforceSingleParent:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFileId()Ljava/lang/String;
    .locals 1

    .line 3588
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->fileId:Ljava/lang/String;

    return-object v0
.end method

.method public getIgnoreDefaultVisibility()Ljava/lang/Boolean;
    .locals 1

    .line 3662
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ignoreDefaultVisibility:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getIncludeLabels()Ljava/lang/String;
    .locals 1

    .line 3715
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->includeLabels:Ljava/lang/String;

    return-object v0
.end method

.method public getIncludePermissionsForView()Ljava/lang/String;
    .locals 1

    .line 3737
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->includePermissionsForView:Ljava/lang/String;

    return-object v0
.end method

.method public getKeepRevisionForever()Ljava/lang/Boolean;
    .locals 1

    .line 3762
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->keepRevisionForever:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOcrLanguage()Ljava/lang/String;
    .locals 1

    .line 3811
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocrLanguage:Ljava/lang/String;

    return-object v0
.end method

.method public getSupportsAllDrives()Ljava/lang/Boolean;
    .locals 1

    .line 3827
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsAllDrives:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getSupportsTeamDrives()Ljava/lang/Boolean;
    .locals 1

    .line 3870
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsTeamDrives:Ljava/lang/Boolean;

    return-object v0
.end method

.method public isEnforceSingleParent()Z
    .locals 2

    .line 3641
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->enforceSingleParent:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 3644
    :cond_0
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->enforceSingleParent:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public isIgnoreDefaultVisibility()Z
    .locals 2

    .line 3700
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ignoreDefaultVisibility:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 3703
    :cond_0
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ignoreDefaultVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public isKeepRevisionForever()Z
    .locals 2

    .line 3798
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->keepRevisionForever:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 3801
    :cond_0
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->keepRevisionForever:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public isSupportsAllDrives()Z
    .locals 2

    .line 3857
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsAllDrives:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 3860
    :cond_0
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsAllDrives:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public isSupportsTeamDrives()Z
    .locals 2

    .line 3900
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsTeamDrives:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/google/api/client/util/Data;->NULL_BOOLEAN:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 3903
    :cond_0
    iget-object v0, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsTeamDrives:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/Drive$Files$Copy;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/googleapis/services/json/AbstractGoogleJsonClientRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/Drive$Files$Copy;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/client/util/GenericData;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/Drive$Files$Copy;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3908
    invoke-super {p0, p1, p2}, Lcom/google/api/services/drive/DriveRequest;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1, p2}, Lcom/google/api/services/drive/Drive$Files$Copy;->set(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3548
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setAlt(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setEnforceSingleParent(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3616
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->enforceSingleParent:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3553
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setFields(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setFileId(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3593
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->fileId:Ljava/lang/String;

    return-object p0
.end method

.method public setIgnoreDefaultVisibility(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3672
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ignoreDefaultVisibility:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setIncludeLabels(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3722
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->includeLabels:Ljava/lang/String;

    return-object p0
.end method

.method public setIncludePermissionsForView(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3745
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->includePermissionsForView:Ljava/lang/String;

    return-object p0
.end method

.method public setKeepRevisionForever(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3771
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->keepRevisionForever:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3558
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setKey(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setKey(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3563
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setOauthToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setOcrLanguage(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3816
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->ocrLanguage:Ljava/lang/String;

    return-object p0
.end method

.method public setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3568
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setPrettyPrint(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3573
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setQuotaUser(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method

.method public setSupportsAllDrives(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3832
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsAllDrives:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setSupportsTeamDrives(Ljava/lang/Boolean;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3875
    iput-object p1, p0, Lcom/google/api/services/drive/Drive$Files$Copy;->supportsTeamDrives:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;
    .locals 0

    .line 3578
    invoke-super {p0, p1}, Lcom/google/api/services/drive/DriveRequest;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;

    move-result-object p1

    check-cast p1, Lcom/google/api/services/drive/Drive$Files$Copy;

    return-object p1
.end method

.method public bridge synthetic setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/DriveRequest;
    .locals 0

    .line 3522
    invoke-virtual {p0, p1}, Lcom/google/api/services/drive/Drive$Files$Copy;->setUserIp(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Copy;

    move-result-object p1

    return-object p1
.end method
