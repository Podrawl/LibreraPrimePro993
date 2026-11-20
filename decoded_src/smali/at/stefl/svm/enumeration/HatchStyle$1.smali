.class Lat/stefl/svm/enumeration/HatchStyle$1;
.super Ljava/lang/Object;
.source "HatchStyle.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/svm/enumeration/HatchStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "Lat/stefl/svm/enumeration/HatchStyle;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(Lat/stefl/svm/enumeration/HatchStyle;)Ljava/lang/Integer;
    .locals 0

    .line 19
    invoke-static {p1}, Lat/stefl/svm/enumeration/HatchStyle;->-$$Nest$fgetcode(Lat/stefl/svm/enumeration/HatchStyle;)I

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

    .line 15
    check-cast p1, Lat/stefl/svm/enumeration/HatchStyle;

    invoke-virtual {p0, p1}, Lat/stefl/svm/enumeration/HatchStyle$1;->transform(Lat/stefl/svm/enumeration/HatchStyle;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
