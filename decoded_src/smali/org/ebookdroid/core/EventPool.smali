.class public Lorg/ebookdroid/core/EventPool;
.super Ljava/lang/Object;
.source "EventPool.java"


# static fields
.field private static final childLoadedEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventChildLoaded;",
            ">;"
        }
    .end annotation
.end field

.field private static final drawEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventDraw;",
            ">;"
        }
    .end annotation
.end field

.field private static final resetEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventReset;",
            ">;"
        }
    .end annotation
.end field

.field private static final scrollDownEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventScrollDown;",
            ">;"
        }
    .end annotation
.end field

.field private static final scrollToEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventScrollTo;",
            ">;"
        }
    .end annotation
.end field

.field private static final scrollUpEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventScrollUp;",
            ">;"
        }
    .end annotation
.end field

.field private static final zoomInEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventZoomIn;",
            ">;"
        }
    .end annotation
.end field

.field private static final zoomOutEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/ebookdroid/core/EventZoomOut;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->drawEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 14
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->resetEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 16
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->scrollUpEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 17
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->scrollDownEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->scrollToEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 19
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->childLoadedEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 21
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->zoomInEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 22
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventPool;->zoomOutEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newEventChildLoaded(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/Rect;)Lorg/ebookdroid/core/EventChildLoaded;
    .locals 2

    .line 82
    sget-object v0, Lorg/ebookdroid/core/EventPool;->childLoadedEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/EventChildLoaded;

    if-nez v1, :cond_0

    .line 84
    new-instance v1, Lorg/ebookdroid/core/EventChildLoaded;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventChildLoaded;-><init>(Ljava/util/Queue;)V

    .line 86
    :cond_0
    invoke-virtual {v1, p0, p1, p2}, Lorg/ebookdroid/core/EventChildLoaded;->init(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/Rect;)V

    return-object v1
.end method

.method public static newEventDraw(Lorg/ebookdroid/core/EventDraw;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)Lorg/ebookdroid/core/EventDraw;
    .locals 2

    .line 34
    sget-object v0, Lorg/ebookdroid/core/EventPool;->drawEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/EventDraw;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lorg/ebookdroid/core/EventDraw;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventDraw;-><init>(Ljava/util/Queue;)V

    .line 38
    :cond_0
    invoke-virtual {v1, p0, p1, p2}, Lorg/ebookdroid/core/EventDraw;->init(Lorg/ebookdroid/core/EventDraw;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)V

    return-object v1
.end method

.method public static newEventDraw(Lorg/ebookdroid/core/ViewState;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)Lorg/ebookdroid/core/EventDraw;
    .locals 2

    .line 25
    sget-object v0, Lorg/ebookdroid/core/EventPool;->drawEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/EventDraw;

    if-nez v1, :cond_0

    .line 27
    new-instance v1, Lorg/ebookdroid/core/EventDraw;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventDraw;-><init>(Ljava/util/Queue;)V

    .line 29
    :cond_0
    invoke-virtual {v1, p0, p1, p2}, Lorg/ebookdroid/core/EventDraw;->init(Lorg/ebookdroid/core/ViewState;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)V

    return-object v1
.end method

.method public static newEventReset(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)Lorg/ebookdroid/core/EventReset;
    .locals 2

    .line 44
    sget-object v0, Lorg/ebookdroid/core/EventPool;->resetEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/EventReset;

    if-nez v1, :cond_0

    .line 46
    new-instance v1, Lorg/ebookdroid/core/EventReset;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventReset;-><init>(Ljava/util/Queue;)V

    .line 48
    :cond_0
    invoke-virtual {v1, p0, p1, p2}, Lorg/ebookdroid/core/EventReset;->init(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)V

    return-object v1
.end method

.method public static newEventScroll(Lorg/ebookdroid/core/AbstractViewController;I)Lorg/ebookdroid/core/AbstractEventScroll;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/AbstractViewController;",
            "I)",
            "Lorg/ebookdroid/core/AbstractEventScroll<",
            "*>;"
        }
    .end annotation

    if-lez p1, :cond_0

    .line 55
    sget-object p1, Lorg/ebookdroid/core/EventPool;->scrollUpEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 56
    sget-object p1, Lorg/ebookdroid/core/EventPool;->scrollDownEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/AbstractEventScroll;

    if-nez v0, :cond_1

    .line 58
    new-instance v0, Lorg/ebookdroid/core/EventScrollDown;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/EventScrollDown;-><init>(Ljava/util/Queue;)V

    goto :goto_0

    .line 61
    :cond_0
    sget-object p1, Lorg/ebookdroid/core/EventPool;->scrollDownEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 62
    sget-object p1, Lorg/ebookdroid/core/EventPool;->scrollUpEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/AbstractEventScroll;

    if-nez v0, :cond_1

    .line 64
    new-instance v0, Lorg/ebookdroid/core/EventScrollUp;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/EventScrollUp;-><init>(Ljava/util/Queue;)V

    .line 67
    :cond_1
    :goto_0
    invoke-virtual {v0, p0}, Lorg/ebookdroid/core/AbstractEventScroll;->init(Lorg/ebookdroid/core/AbstractViewController;)V

    return-object v0
.end method

.method public static newEventScrollTo(Lorg/ebookdroid/core/AbstractViewController;I)Lorg/ebookdroid/core/EventScrollTo;
    .locals 2

    .line 72
    sget-object v0, Lorg/ebookdroid/core/EventPool;->scrollToEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/EventScrollTo;

    if-nez v1, :cond_0

    .line 74
    new-instance v1, Lorg/ebookdroid/core/EventScrollTo;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventScrollTo;-><init>(Ljava/util/Queue;)V

    .line 76
    :cond_0
    invoke-virtual {v1, p0, p1}, Lorg/ebookdroid/core/EventScrollTo;->init(Lorg/ebookdroid/core/AbstractViewController;I)V

    return-object v1
.end method

.method public static newEventZoom(Lorg/ebookdroid/core/AbstractViewController;FFZ)Lorg/ebookdroid/core/AbstractEventZoom;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/AbstractViewController;",
            "FFZ)",
            "Lorg/ebookdroid/core/AbstractEventZoom<",
            "*>;"
        }
    .end annotation

    cmpl-float v0, p2, p1

    if-lez v0, :cond_0

    .line 94
    sget-object v0, Lorg/ebookdroid/core/EventPool;->zoomInEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/AbstractEventZoom;

    if-nez v1, :cond_1

    .line 96
    new-instance v1, Lorg/ebookdroid/core/EventZoomIn;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventZoomIn;-><init>(Ljava/util/Queue;)V

    goto :goto_0

    .line 99
    :cond_0
    sget-object v0, Lorg/ebookdroid/core/EventPool;->zoomOutEvents:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/AbstractEventZoom;

    if-nez v1, :cond_1

    .line 101
    new-instance v1, Lorg/ebookdroid/core/EventZoomOut;

    invoke-direct {v1, v0}, Lorg/ebookdroid/core/EventZoomOut;-><init>(Ljava/util/Queue;)V

    .line 104
    :cond_1
    :goto_0
    invoke-virtual {v1, p0, p1, p2, p3}, Lorg/ebookdroid/core/AbstractEventZoom;->init(Lorg/ebookdroid/core/AbstractViewController;FFZ)V

    return-object v1
.end method
