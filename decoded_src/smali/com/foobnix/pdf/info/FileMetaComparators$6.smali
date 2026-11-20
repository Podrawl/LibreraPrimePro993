.class Lcom/foobnix/pdf/info/FileMetaComparators$6;
.super Ljava/lang/Object;
.source "FileMetaComparators.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/FileMetaComparators;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/dao2/FileMeta;)I
    .locals 2

    .line 66
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/foobnix/drive/GFile;->getLastModified(Ljava/io/File;)J

    move-result-wide v0

    new-instance p1, Ljava/io/File;

    .line 67
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->getLastModified(Ljava/io/File;)J

    move-result-wide p1

    .line 66
    invoke-static {v0, v1, p1, p2}, Lcom/foobnix/pdf/info/FileMetaComparators;->compareLong(JJ)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x1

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

    .line 63
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    check-cast p2, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/FileMetaComparators$6;->compare(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/dao2/FileMeta;)I

    move-result p1

    return p1
.end method
