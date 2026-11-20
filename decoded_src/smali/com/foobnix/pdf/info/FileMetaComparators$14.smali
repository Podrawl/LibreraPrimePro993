.class Lcom/foobnix/pdf/info/FileMetaComparators$14;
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

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/dao2/FileMeta;)I
    .locals 1

    .line 144
    :try_start_0
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 145
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 146
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 148
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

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

    .line 141
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    check-cast p2, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/FileMetaComparators$14;->compare(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/dao2/FileMeta;)I

    move-result p1

    return p1
.end method
