.class public Lorg/ebookdroid/core/EventDraw;
.super Ljava/lang/Object;
.source "EventDraw.java"

# interfaces
.implements Lorg/ebookdroid/core/IEvent;


# static fields
.field static rect:Landroid/graphics/Paint;


# instance fields
.field private base:Lorg/ebookdroid/ui/viewer/IActivityController;

.field public canvas:Landroid/graphics/Canvas;

.field private final eventQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventDraw;",
            ">;"
        }
    .end annotation
.end field

.field final fixedPageBounds:Landroid/graphics/RectF;

.field public level:Lorg/ebookdroid/core/PageTreeLevel;

.field pageBounds:Landroid/graphics/RectF;

.field paintWrods:Landroid/graphics/Paint;

.field public viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    const v1, -0xbbbbbc

    .line 34
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    sget-object v0, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 36
    sget-object v0, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method constructor <init>(Ljava/util/Queue;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventDraw;",
            ">;)V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/EventDraw;->paintWrods:Landroid/graphics/Paint;

    .line 50
    iput-object p1, p0, Lorg/ebookdroid/core/EventDraw;->eventQueue:Ljava/util/Queue;

    const/16 p1, 0x3c

    .line 51
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 52
    iget-object p1, p0, Lorg/ebookdroid/core/EventDraw;->paintWrods:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 53
    iget-object p1, p0, Lorg/ebookdroid/core/EventDraw;->paintWrods:Landroid/graphics/Paint;

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

.method private drawPageLinks(Lorg/ebookdroid/core/Page;)V
    .locals 10

    .line 223
    iget-object v0, p1, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 227
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->paintWrods:Landroid/graphics/Paint;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v1, :cond_1

    const v1, -0xffff01

    goto :goto_0

    :cond_1
    const/16 v1, -0x100

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->paintWrods:Landroid/graphics/Paint;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 230
    iget-object v0, p1, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/codec/PageLink;

    .line 231
    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {p1, v2, v1}, Lorg/ebookdroid/core/Page;->getLinkSourceRect(Landroid/graphics/RectF;Lorg/ebookdroid/core/codec/PageLink;)Landroid/graphics/RectF;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 233
    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, v2, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    neg-float v2, v2

    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, v3, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    neg-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 235
    iget-object v4, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget v5, v1, Landroid/graphics/RectF;->left:F

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    iget v7, v1, Landroid/graphics/RectF;->right:F

    iget v8, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v9, p0, Lorg/ebookdroid/core/EventDraw;->paintWrods:Landroid/graphics/Paint;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_3
    :goto_2
    return-void
.end method

.method private drawSelectedText(Lorg/ebookdroid/core/Page;)V
    .locals 5

    .line 251
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 252
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v1, :cond_0

    const v1, -0xffff01

    goto :goto_0

    :cond_0
    const/16 v1, -0x100

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v1, 0x3c

    .line 253
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 255
    iget-object v1, p1, Lorg/ebookdroid/core/Page;->selectionAnnotion:Landroid/graphics/RectF;

    if-eqz v1, :cond_1

    .line 256
    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p1, Lorg/ebookdroid/core/Page;->selectionAnnotion:Landroid/graphics/RectF;

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {p1, v1, v2}, Lorg/ebookdroid/core/Page;->getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 257
    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, v2, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    neg-float v2, v2

    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, v3, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    neg-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 258
    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v2, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 261
    :cond_1
    iget-object v1, p1, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    .line 264
    :cond_2
    iget-object v1, p1, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 265
    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {p1, v3, v4}, Lorg/ebookdroid/core/Page;->getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v2

    .line 266
    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, v3, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    neg-float v3, v3

    iget-object v4, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v4, v4, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    neg-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->offset(FF)V

    .line 267
    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_1

    :cond_3
    :goto_2
    return-void
.end method

.method private drawSomething(Lorg/ebookdroid/core/Page;)V
    .locals 3

    .line 241
    new-instance v0, Landroid/graphics/RectF;

    const v1, 0x3dcccccd    # 0.1f

    const v2, 0x3e99999a    # 0.3f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 242
    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {p1, v1, v2}, Lorg/ebookdroid/core/Page;->getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 243
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    neg-float v0, v0

    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, v1, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 244
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v1, -0xff01

    .line 245
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v1, 0x28

    .line 246
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 247
    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected drawPageBackground(Lorg/ebookdroid/core/Page;)V
    .locals 4

    .line 199
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 200
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "canvas is null"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 204
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 205
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, v1, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    neg-float v1, v1

    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, v2, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    neg-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 207
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v0, v0, Lorg/ebookdroid/core/PagePaint;->fillPaint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 208
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, v2, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v2, v2, Lorg/ebookdroid/core/PagePaint;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 210
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v0, v0, Lorg/ebookdroid/core/PagePaint;->textPaint:Landroid/text/TextPaint;

    const/16 v1, 0x10

    .line 212
    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->spToPx(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 213
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v3, Lcom/foobnix/pdf/info/R$string;->page:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 216
    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1, p1, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method init(Lorg/ebookdroid/core/EventDraw;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)V
    .locals 0

    .line 65
    iput-object p3, p0, Lorg/ebookdroid/core/EventDraw;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    .line 66
    iget-object p3, p1, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iput-object p3, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 67
    iget-object p1, p1, Lorg/ebookdroid/core/EventDraw;->level:Lorg/ebookdroid/core/PageTreeLevel;

    iput-object p1, p0, Lorg/ebookdroid/core/EventDraw;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 68
    iput-object p2, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    return-void
.end method

.method init(Lorg/ebookdroid/core/ViewState;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 58
    iput-object p3, p0, Lorg/ebookdroid/core/EventDraw;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    .line 59
    iget p1, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-static {p1}, Lorg/ebookdroid/core/PageTreeLevel;->getLevel(F)Lorg/ebookdroid/core/PageTreeLevel;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/EventDraw;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 60
    iput-object p2, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    return-void
.end method

.method public paintChild(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z
    .locals 6

    .line 194
    iget-object p1, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {p2, p1}, Lorg/ebookdroid/core/PageTreeNode;->getTargetRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v4

    .line 195
    iget-object v0, p2, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object p1, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, p1, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object p1, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, p1, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->drawBitmap(Landroid/graphics/Canvas;Lorg/ebookdroid/core/PagePaint;Landroid/graphics/PointF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method public process()Lorg/ebookdroid/core/ViewState;
    .locals 3

    .line 88
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v0, v0, Lorg/ebookdroid/core/PagePaint;->backgroundFillPaint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getForegroundColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, v2, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v2, v2, Lorg/ebookdroid/core/PagePaint;->backgroundFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 93
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    invoke-interface {v0, p0}, Lorg/ebookdroid/ui/viewer/IViewController;->drawView(Lorg/ebookdroid/core/EventDraw;)V

    .line 94
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    invoke-virtual {p0}, Lorg/ebookdroid/core/EventDraw;->release()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/ebookdroid/core/EventDraw;->release()V

    .line 97
    throw v0
.end method

.method public process(Lorg/ebookdroid/core/Page;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 102
    iget-object v2, v0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v2, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v2

    iput-object v2, v0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    .line 104
    invoke-virtual/range {p0 .. p1}, Lorg/ebookdroid/core/EventDraw;->drawPageBackground(Lorg/ebookdroid/core/Page;)V

    .line 106
    iget-object v2, v1, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    invoke-virtual {v0, v2}, Lorg/ebookdroid/core/EventDraw;->process(Lorg/ebookdroid/core/PageTree;)Z

    move-result v2

    .line 108
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBookBackgroundImage()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 111
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBackgroundImage()Landroid/graphics/Bitmap;

    move-result-object v3

    .line 112
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 113
    iget-object v5, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    .line 114
    iget-object v6, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    .line 115
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v5, v7

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 116
    iget-object v5, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v6, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 118
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v6, 0x0

    .line 119
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 120
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 121
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setDither(Z)V

    .line 123
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTransparencyInt()I

    move-result v6

    rsub-int v6, v6, 0xff

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 124
    iget-object v6, v0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v6, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 131
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowLastPageRed:Z

    const/4 v4, 0x3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v3, v4, :cond_1

    iget-boolean v3, v1, Lorg/ebookdroid/core/Page;->isLastPage:Z

    if-eqz v3, :cond_1

    .line 132
    sget-object v3, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    const/high16 v5, -0x10000

    const/16 v6, 0x96

    invoke-static {v5, v6}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    sget-object v3, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    iget-object v6, v0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    sub-float v7, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_25:I

    int-to-float v5, v5

    sub-float v8, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    add-float v9, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    add-float v10, v3, v5

    sget-object v11, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 135
    iget-object v12, v0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    sub-float v13, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    div-float/2addr v5, v6

    sub-float/2addr v3, v5

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_5:I

    int-to-float v5, v5

    sub-float v14, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    add-float v15, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v5, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v6

    sub-float v16, v3, v5

    sget-object v17, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 137
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowLineDividing:Z

    if-eqz v3, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v3, v4, :cond_2

    .line 138
    sget-object v3, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    const v5, -0x777778

    const/16 v6, 0xc8

    invoke-static {v5, v6}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    sget-object v3, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 140
    iget-object v6, v0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    sub-float v7, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_2:I

    int-to-float v5, v5

    sub-float v8, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    add-float v9, v3, v5

    iget-object v3, v0, Lorg/ebookdroid/core/EventDraw;->fixedPageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_1:I

    int-to-float v5, v5

    add-float v10, v3, v5

    sget-object v11, Lorg/ebookdroid/core/EventDraw;->rect:Landroid/graphics/Paint;

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 147
    :cond_2
    :goto_0
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->readingMode:I

    if-eq v3, v4, :cond_3

    .line 148
    invoke-direct/range {p0 .. p1}, Lorg/ebookdroid/core/EventDraw;->drawPageLinks(Lorg/ebookdroid/core/Page;)V

    .line 152
    :cond_3
    invoke-direct/range {p0 .. p1}, Lorg/ebookdroid/core/EventDraw;->drawSelectedText(Lorg/ebookdroid/core/Page;)V

    return v2
.end method

.method public process(Lorg/ebookdroid/core/PageTree;)Z
    .locals 1

    .line 159
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->level:Lorg/ebookdroid/core/PageTreeLevel;

    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/core/EventDraw;->process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z

    move-result p1

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z
    .locals 1

    const/4 v0, 0x0

    .line 164
    invoke-virtual {p1, p0, p2, v0}, Lorg/ebookdroid/core/PageTree;->process(Lorg/ebookdroid/core/IEvent;Lorg/ebookdroid/core/PageTreeLevel;Z)Z

    move-result p1

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 8

    .line 169
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/PageTreeNode;->getTargetRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v5

    .line 171
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, v5}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 176
    :cond_0
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, v0, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v4, v0, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    move-object v6, v5

    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->drawBitmap(Landroid/graphics/Canvas;Lorg/ebookdroid/core/PagePaint;Landroid/graphics/PointF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    const/4 v7, 0x1

    if-eqz v0, :cond_1

    return v7

    .line 180
    :cond_1
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    if-eqz v0, :cond_2

    .line 181
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v1, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->getTargetRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    .line 182
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v1, v1, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    iget-object v2, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, v3, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iget-object v4, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v4, v4, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    move-object v6, v5

    move-object v5, v0

    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->drawBitmap(Landroid/graphics/Canvas;Lorg/ebookdroid/core/PagePaint;Landroid/graphics/PointF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    move-object v5, v6

    if-eqz v0, :cond_2

    return v7

    .line 187
    :cond_2
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    invoke-virtual {v0, p0, p1, v5}, Lorg/ebookdroid/core/PageTree;->paintChildren(Lorg/ebookdroid/core/EventDraw;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method release()V
    .locals 1

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lorg/ebookdroid/core/EventDraw;->canvas:Landroid/graphics/Canvas;

    .line 73
    iput-object v0, p0, Lorg/ebookdroid/core/EventDraw;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 74
    iput-object v0, p0, Lorg/ebookdroid/core/EventDraw;->pageBounds:Landroid/graphics/RectF;

    .line 75
    iput-object v0, p0, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 76
    iget-object v0, p0, Lorg/ebookdroid/core/EventDraw;->eventQueue:Ljava/util/Queue;

    invoke-interface {v0, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
