.class Lat/stefl/svm/enumeration/ActionType$1;
.super Ljava/lang/Object;
.source "ActionType.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/svm/enumeration/ActionType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "Lat/stefl/svm/enumeration/ActionType;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(Lat/stefl/svm/enumeration/ActionType;)Ljava/lang/Integer;
    .locals 0

    .line 101
    invoke-static {p1}, Lat/stefl/svm/enumeration/ActionType;->-$$Nest$fgetcode(Lat/stefl/svm/enumeration/ActionType;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic transform(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 97
    check-cast p1, Lat/stefl/svm/enumeration/ActionType;

    invoke-virtual {p0, p1}, Lat/stefl/svm/enumeration/ActionType$1;->transform(Lat/stefl/svm/enumeration/ActionType;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
