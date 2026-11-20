.class public Lcom/cloudrail/si/interfaces/CloudStorage;
.super Ljava/lang/Object;
.source "CloudStorage.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFolder(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public download(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public exists(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getAllocation()Lcom/cloudrail/si/types/SpaceAllocation;
    .locals 1

    .line 33
    new-instance v0, Lcom/cloudrail/si/types/SpaceAllocation;

    invoke-direct {v0}, Lcom/cloudrail/si/types/SpaceAllocation;-><init>()V

    return-object v0
.end method

.method public getChildren(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/cloudrail/si/types/CloudMetaData;",
            ">;"
        }
    .end annotation

    .line 14
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getUserLogin()Ljava/lang/String;
    .locals 1

    .line 44
    const-string v0, ""

    return-object v0
.end method

.method public loadAsString(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public login()V
    .locals 0

    return-void
.end method

.method public logout()V
    .locals 0

    return-void
.end method

.method public saveAsString()Ljava/lang/String;
    .locals 1

    .line 40
    const-string v0, ""

    return-object v0
.end method

.method public upload(Ljava/lang/String;Ljava/io/FileInputStream;JZ)V
    .locals 0

    return-void
.end method

.method public useAdvancedAuthentication()V
    .locals 0

    return-void
.end method
