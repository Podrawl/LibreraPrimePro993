.class Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;
.super Ljava/lang/Object;
.source "DecodeServiceBase.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TaskComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/ebookdroid/core/DecodeServiceBase$Task;",
        ">;"
    }
.end annotation


# instance fields
.field final cmp:Lorg/ebookdroid/core/PageTreeNodeComparator;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;Lorg/ebookdroid/core/ViewState;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 859
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 860
    new-instance p1, Lorg/ebookdroid/core/PageTreeNodeComparator;

    invoke-direct {p1, p2}, Lorg/ebookdroid/core/PageTreeNodeComparator;-><init>(Lorg/ebookdroid/core/ViewState;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;->cmp:Lorg/ebookdroid/core/PageTreeNodeComparator;

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 855
    check-cast p1, Lorg/ebookdroid/core/DecodeServiceBase$Task;

    check-cast p2, Lorg/ebookdroid/core/DecodeServiceBase$Task;

    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;->compare(Lorg/ebookdroid/core/DecodeServiceBase$Task;Lorg/ebookdroid/core/DecodeServiceBase$Task;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/ebookdroid/core/DecodeServiceBase$Task;Lorg/ebookdroid/core/DecodeServiceBase$Task;)I
    .locals 2

    .line 865
    iget v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$Task;->priority:I

    iget v1, p2, Lorg/ebookdroid/core/DecodeServiceBase$Task;->priority:I

    if-ge v0, v1, :cond_0

    const/4 p1, -0x1

    return p1

    .line 868
    :cond_0
    iget v0, p2, Lorg/ebookdroid/core/DecodeServiceBase$Task;->priority:I

    iget v1, p1, Lorg/ebookdroid/core/DecodeServiceBase$Task;->priority:I

    if-ge v0, v1, :cond_1

    const/4 p1, 0x1

    return p1

    .line 872
    :cond_1
    instance-of v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    if-eqz v0, :cond_3

    instance-of v0, p2, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    if-eqz v0, :cond_3

    .line 873
    check-cast p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    .line 874
    check-cast p2, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    .line 876
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;->cmp:Lorg/ebookdroid/core/PageTreeNodeComparator;

    if-eqz v0, :cond_2

    .line 877
    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object p2, p2, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    invoke-virtual {v0, p1, p2}, Lorg/ebookdroid/core/PageTreeNodeComparator;->compare(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/PageTreeNode;)I

    move-result p1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1

    .line 882
    :cond_3
    iget-wide v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$Task;->id:J

    iget-wide p1, p2, Lorg/ebookdroid/core/DecodeServiceBase$Task;->id:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method
