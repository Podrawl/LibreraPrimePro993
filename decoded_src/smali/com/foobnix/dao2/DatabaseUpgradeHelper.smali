.class public Lcom/foobnix/dao2/DatabaseUpgradeHelper;
.super Lcom/foobnix/dao2/DaoMaster$OpenHelper;
.source "DatabaseUpgradeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV3;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV4;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV5;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV6;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV7;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV8;,
        Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV9;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lcom/foobnix/dao2/DaoMaster$OpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private getMigrations()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;",
            ">;"
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 36
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV3;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV3;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV4;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV4;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV5;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV5;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV6;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV6;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV7;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV7;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV8;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV8;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV9;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV9;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    new-instance v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$1;

    invoke-direct {v1, p0}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$1;-><init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper;)V

    .line 50
    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method


# virtual methods
.method public onUpgrade(Lorg/greenrobot/greendao/database/Database;II)V
    .locals 4

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Upgrading schema from version "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "greenDAO"

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    invoke-direct {p0}, Lcom/foobnix/dao2/DatabaseUpgradeHelper;->getMigrations()Ljava/util/List;

    move-result-object p3

    .line 24
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;

    .line 25
    invoke-interface {v1}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;->getVersion()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge p2, v2, :cond_0

    .line 26
    invoke-interface {v1, p1}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;->runMigration(Lorg/greenrobot/greendao/database/Database;)V

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Upgrading schema run "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;->getVersion()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    return-void
.end method
