.class Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV8;
.super Ljava/lang/Object;
.source "DatabaseUpgradeHelper.java"

# interfaces
.implements Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/dao2/DatabaseUpgradeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MigrationV8"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/dao2/DatabaseUpgradeHelper-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/dao2/DatabaseUpgradeHelper$MigrationV8;-><init>()V

    return-void
.end method


# virtual methods
.method public getVersion()Ljava/lang/Integer;
    .locals 1

    const/16 v0, 0x8

    .line 129
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public runMigration(Lorg/greenrobot/greendao/database/Database;)V
    .locals 2

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ALTER TABLE FILE_META ADD COLUMN "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->ParentPath:Lorg/greenrobot/greendao/Property;

    iget-object v1, v1, Lorg/greenrobot/greendao/Property;->columnName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " TEXT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/greenrobot/greendao/database/Database;->execSQL(Ljava/lang/String;)V

    return-void
.end method
