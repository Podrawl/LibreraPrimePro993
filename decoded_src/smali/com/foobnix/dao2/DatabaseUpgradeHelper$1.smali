.class Lcom/foobnix/dao2/DatabaseUpgradeHelper$1;
.super Ljava/lang/Object;
.source "DatabaseUpgradeHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/dao2/DatabaseUpgradeHelper;->getMigrations()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;)I
    .locals 0

    .line 47
    invoke-interface {p1}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;->getVersion()Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;->getVersion()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 44
    check-cast p1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;

    check-cast p2, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$1;->compare(Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;)I

    move-result p1

    return p1
.end method
