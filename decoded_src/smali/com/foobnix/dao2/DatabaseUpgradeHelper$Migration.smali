.class interface abstract Lcom/foobnix/dao2/DatabaseUpgradeHelper$Migration;
.super Ljava/lang/Object;
.source "DatabaseUpgradeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/dao2/DatabaseUpgradeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Migration"
.end annotation


# virtual methods
.method public abstract getVersion()Ljava/lang/Integer;
.end method

.method public abstract runMigration(Lorg/greenrobot/greendao/database/Database;)V
.end method
