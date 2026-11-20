.class public interface abstract Lorg/ebookdroid/ui/viewer/IViewController;
.super Ljava/lang/Object;
.source "IViewController.java"

# interfaces
.implements Lorg/ebookdroid/core/events/ZoomListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;
    }
.end annotation


# virtual methods
.method public abstract calcPageBounds(Lorg/ebookdroid/common/settings/types/PageAlign;FII)Landroid/graphics/RectF;
.end method

.method public abstract calculateCurrentPage(Lorg/ebookdroid/core/ViewState;II)I
.end method

.method public abstract clearSelectedText()V
.end method

.method public abstract drawView(Lorg/ebookdroid/core/EventDraw;)V
.end method

.method public abstract getBase()Lorg/ebookdroid/ui/viewer/IActivityController;
.end method

.method public abstract getBottomScrollLimit()I
.end method

.method public abstract getFirstVisiblePage()I
.end method

.method public abstract getLastVisiblePage()I
.end method

.method public abstract getScrollLimits()Landroid/graphics/Rect;
.end method

.method public abstract getView()Lorg/ebookdroid/ui/viewer/IView;
.end method

.method public abstract goToLink(ILandroid/graphics/RectF;Z)Lorg/ebookdroid/core/ViewState;
.end method

.method public abstract goToPage(I)Lorg/ebookdroid/core/ViewState;
.end method

.method public abstract goToPage(IFF)Lorg/ebookdroid/core/ViewState;
.end method

.method public abstract goToPage(IZ)Lorg/ebookdroid/core/ViewState;
.end method

.method public abstract goToPageAndCenter(I)Lorg/ebookdroid/core/ViewState;
.end method

.method public abstract init(Lorg/emdev/ui/progress/IProgressIndicator;)V
.end method

.method public abstract invalidatePageSizes(Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Lorg/ebookdroid/core/Page;)V
.end method

.method public abstract invalidateScroll()V
.end method

.method public abstract isInitialized()Z
.end method

.method public abstract isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z
.end method

.method public abstract onDestroy()V
.end method

.method public abstract onLayoutChanged(Z)Z
.end method

.method public abstract onScrollChanged(II)V
.end method

.method public abstract onTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public abstract pageUpdated(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/Page;)V
.end method

.method public abstract redrawView()V
.end method

.method public abstract redrawView(Lorg/ebookdroid/core/ViewState;)V
.end method

.method public abstract setAlign(Lorg/ebookdroid/common/settings/types/PageAlign;)V
.end method

.method public abstract show()V
.end method

.method public abstract toggleRenderingEffects()V
.end method

.method public abstract updateAnimationType()V
.end method

.method public abstract updateMemorySettings()V
.end method
