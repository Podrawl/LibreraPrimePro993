.class Lcom/foobnix/pdf/info/FileMetaComparators$5;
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
        "Lcom/foobnix/model/SimpleMeta;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/model/SimpleMeta;Lcom/foobnix/model/SimpleMeta;)I
    .locals 2

    .line 57
    :try_start_0
    iget-wide v0, p1, Lcom/foobnix/model/SimpleMeta;->time:J

    iget-wide p1, p2, Lcom/foobnix/model/SimpleMeta;->time:J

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

    .line 54
    check-cast p1, Lcom/foobnix/model/SimpleMeta;

    check-cast p2, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/FileMetaComparators$5;->compare(Lcom/foobnix/model/SimpleMeta;Lcom/foobnix/model/SimpleMeta;)I

    move-result p1

    return p1
.end method
