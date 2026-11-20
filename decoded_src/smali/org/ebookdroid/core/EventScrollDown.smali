.class public Lorg/ebookdroid/core/EventScrollDown;
.super Lorg/ebookdroid/core/AbstractEventScroll;
.source "EventScrollDown.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/ebookdroid/core/AbstractEventScroll<",
        "Lorg/ebookdroid/core/EventScrollDown;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/Queue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventScrollDown;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1}, Lorg/ebookdroid/core/AbstractEventScroll;-><init>(Ljava/util/Queue;)V

    return-void
.end method


# virtual methods
.method protected calculatePageVisibility(Lorg/ebookdroid/core/ViewState;)Lorg/ebookdroid/core/ViewState;
    .locals 6

    .line 20
    iget-object v0, p0, Lorg/ebookdroid/core/EventScrollDown;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v0, v0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v0

    .line 21
    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 25
    :cond_0
    iget-object v1, p1, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v1, v1, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    .line 26
    iget-object v2, p1, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v2, v2, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    .line 28
    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->isNotEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5

    move v2, v1

    .line 29
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    .line 30
    iget-object v3, p0, Lorg/ebookdroid/core/EventScrollDown;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    aget-object v4, v0, v2

    invoke-virtual {v3, v4, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v3

    if-nez v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    :cond_2
    move v2, v1

    .line 38
    :goto_1
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_4

    add-int/lit8 v3, v2, 0x1

    .line 40
    iget-object v4, p0, Lorg/ebookdroid/core/EventScrollDown;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    aget-object v5, v0, v3

    invoke-virtual {v4, v5, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    goto :goto_1

    .line 45
    :cond_4
    :goto_2
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1, v1, v2}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/core/ViewState;II)V

    return-object v0

    .line 48
    :cond_5
    invoke-super {p0, p1}, Lorg/ebookdroid/core/AbstractEventScroll;->calculatePageVisibility(Lorg/ebookdroid/core/ViewState;)Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1
.end method
