.class public abstract Lat/stefl/svm/object/action/SVMAction;
.super Lat/stefl/svm/object/SVMVersionObject;
.source "SVMAction.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lat/stefl/svm/object/SVMVersionObject;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMObject;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    invoke-virtual {p0, p1}, Lat/stefl/svm/object/action/SVMAction;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/action/SVMAction;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    invoke-virtual {p0, p1}, Lat/stefl/svm/object/action/SVMAction;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/action/SVMAction;

    move-result-object p1

    return-object p1
.end method

.method public deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/action/SVMAction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    invoke-super {p0, p1}, Lat/stefl/svm/object/SVMVersionObject;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    move-result-object p1

    check-cast p1, Lat/stefl/svm/object/action/SVMAction;

    return-object p1
.end method

.method public getActionType()Lat/stefl/svm/enumeration/ActionType;
    .locals 1

    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lat/stefl/svm/enumeration/ActionType;->getByClass(Ljava/lang/Class;)Lat/stefl/svm/enumeration/ActionType;

    move-result-object v0

    return-object v0
.end method
