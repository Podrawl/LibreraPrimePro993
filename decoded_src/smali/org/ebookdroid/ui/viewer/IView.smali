.class public interface abstract Lorg/ebookdroid/ui/viewer/IView;
.super Ljava/lang/Object;
.source "IView.java"


# virtual methods
.method public abstract continueScroll()V
.end method

.method public abstract forceFinishScroll()V
.end method

.method public abstract getBase(Landroid/graphics/RectF;)Landroid/graphics/PointF;
.end method

.method public abstract getBase()Lorg/ebookdroid/ui/viewer/IActivityController;
.end method

.method public abstract getHeight()I
.end method

.method public abstract getScrollScaleRatio()F
.end method

.method public abstract getScrollX()I
.end method

.method public abstract getScrollY()I
.end method

.method public abstract getScroller()Landroid/widget/Scroller;
.end method

.method public abstract getView()Landroid/view/View;
.end method

.method public abstract getViewRect()Landroid/graphics/RectF;
.end method

.method public abstract getWidth()I
.end method

.method public abstract invalidateScroll()V
.end method

.method public abstract invalidateScroll(FF)V
.end method

.method public abstract onDestroy()V
.end method

.method public abstract redrawView()V
.end method

.method public abstract redrawView(Lorg/ebookdroid/core/ViewState;)V
.end method

.method public abstract scrollBy(II)V
.end method

.method public abstract scrollTo(II)V
.end method

.method public abstract startFling(FFLandroid/graphics/Rect;)V
.end method

.method public abstract startPageScroll(II)V
.end method

.method public abstract stopScroller()V
.end method
