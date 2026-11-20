.class Lat/stefl/opendocument/java/css/StyleAbsoluteUnit$1;
.super Ljava/lang/Object;
.source "StyleAbsoluteUnit.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 13
    check-cast p1, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit$1;->transform(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public transform(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)Ljava/lang/String;
    .locals 0

    .line 17
    invoke-static {p1}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->-$$Nest$fgetsymbol(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
