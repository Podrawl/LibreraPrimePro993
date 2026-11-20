.class Lcom/foobnix/pdf/info/view/DragingDialogs$29$4;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$29;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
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
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2870
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/model/AppBookmark;)I
    .locals 2

    .line 2872
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortBookmarksOrder:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 2882
    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p1

    invoke-virtual {p2}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1

    .line 2880
    :cond_0
    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getTime()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/foobnix/model/AppBookmark;->getTime()J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1

    .line 2878
    :cond_1
    invoke-virtual {p2}, Lcom/foobnix/model/AppBookmark;->getTime()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getTime()J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1

    .line 2876
    :cond_2
    invoke-virtual {p2}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p2

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1

    .line 2874
    :cond_3
    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p1

    invoke-virtual {p2}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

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

    .line 2870
    check-cast p1, Lcom/foobnix/model/AppBookmark;

    check-cast p2, Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$4;->compare(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/model/AppBookmark;)I

    move-result p1

    return p1
.end method
