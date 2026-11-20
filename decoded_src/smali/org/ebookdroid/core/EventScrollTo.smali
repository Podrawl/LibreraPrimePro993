.class public Lorg/ebookdroid/core/EventScrollTo;
.super Lorg/ebookdroid/core/AbstractEventScroll;
.source "EventScrollTo.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/ebookdroid/core/AbstractEventScroll<",
        "Lorg/ebookdroid/core/EventScrollTo;",
        ">;"
    }
.end annotation


# instance fields
.field public viewIndex:I


# direct methods
.method public constructor <init>(Ljava/util/Queue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventScrollTo;",
            ">;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1}, Lorg/ebookdroid/core/AbstractEventScroll;-><init>(Ljava/util/Queue;)V

    return-void
.end method


# virtual methods
.method protected calculatePageVisibility(Lorg/ebookdroid/core/ViewState;)Lorg/ebookdroid/core/ViewState;
    .locals 6

    .line 27
    iget v0, p0, Lorg/ebookdroid/core/EventScrollTo;->viewIndex:I

    .line 30
    iget-object v1, p0, Lorg/ebookdroid/core/EventScrollTo;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v1

    .line 31
    invoke-static {v1}, Lorg/emdev/utils/LengthUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object p1

    :cond_0
    move v2, v0

    :goto_0
    if-lez v2, :cond_2

    add-int/lit8 v3, v2, -0x1

    .line 37
    iget-object v4, p0, Lorg/ebookdroid/core/EventScrollTo;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    aget-object v5, v1, v3

    invoke-virtual {v4, v5, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    goto :goto_0

    .line 42
    :cond_2
    :goto_1
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    if-ge v0, v3, :cond_4

    add-int/lit8 v3, v0, 0x1

    .line 44
    iget-object v4, p0, Lorg/ebookdroid/core/EventScrollTo;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    aget-object v5, v1, v3

    invoke-virtual {v4, v5, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    move v0, v3

    goto :goto_1

    .line 50
    :cond_4
    :goto_2
    new-instance v1, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v1, p1, v2, v0}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/core/ViewState;II)V

    return-object v1
.end method

.method final init(Lorg/ebookdroid/core/AbstractViewController;I)V
    .locals 0

    .line 16
    invoke-super {p0, p1}, Lorg/ebookdroid/core/AbstractEventScroll;->init(Lorg/ebookdroid/core/AbstractViewController;)V

    .line 17
    iput p2, p0, Lorg/ebookdroid/core/EventScrollTo;->viewIndex:I

    return-void
.end method
