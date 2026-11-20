.class Lcom/foobnix/pdf/info/BookmarksData$2;
.super Ljava/lang/Object;
.source "BookmarksData.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/BookmarksData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/foobnix/model/AppBookmark;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/model/AppBookmark;)I
    .locals 2

    .line 198
    invoke-virtual {p2}, Lcom/foobnix/model/AppBookmark;->getTime()J

    move-result-wide v0

    long-to-float p2, v0

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getTime()J

    move-result-wide v0

    long-to-float p1, v0

    invoke-static {p2, p1}, Ljava/lang/Float;->compare(FF)I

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

    .line 194
    check-cast p1, Lcom/foobnix/model/AppBookmark;

    check-cast p2, Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/BookmarksData$2;->compare(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/model/AppBookmark;)I

    move-result p1

    return p1
.end method
