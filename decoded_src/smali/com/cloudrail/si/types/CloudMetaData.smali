.class public Lcom/cloudrail/si/types/CloudMetaData;
.super Ljava/lang/Object;
.source "CloudMetaData.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFolder()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getImageMetaData()Ljava/lang/String;
    .locals 1

    .line 22
    const-string v0, ""

    return-object v0
.end method

.method public getModifiedAt()Ljava/lang/Long;
    .locals 2

    const-wide/16 v0, 0x0

    .line 12
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 9
    const-string v0, ""

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 6
    const-string v0, ""

    return-object v0
.end method

.method public getSize()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method
