.class public Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;
.super Ljava/lang/Object;
.source "ViewContollerStub.java"

# interfaces
.implements Lorg/ebookdroid/ui/viewer/IViewController;


# static fields
.field public static final STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;

    invoke-direct {v0}, Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;-><init>()V

    sput-object v0, Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public calcPageBounds(Lorg/ebookdroid/common/settings/types/PageAlign;FII)Landroid/graphics/RectF;
    .locals 0

    .line 163
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    return-object p1
.end method

.method public calculateCurrentPage(Lorg/ebookdroid/core/ViewState;II)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public clearSelectedText()V
    .locals 0

    return-void
.end method

.method public drawView(Lorg/ebookdroid/core/EventDraw;)V
    .locals 0

    return-void
.end method

.method public getBase()Lorg/ebookdroid/ui/viewer/IActivityController;
    .locals 1

    .line 91
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;

    return-object v0
.end method

.method public getBottomScrollLimit()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getFirstVisiblePage()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLastVisiblePage()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getScrollLimits()Landroid/graphics/Rect;
    .locals 2

    .line 114
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public getView()Lorg/ebookdroid/ui/viewer/IView;
    .locals 1

    .line 96
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ViewStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewStub;

    return-object v0
.end method

.method public goToLink(ILandroid/graphics/RectF;Z)Lorg/ebookdroid/core/ViewState;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public goToPage(I)Lorg/ebookdroid/core/ViewState;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public goToPage(IFF)Lorg/ebookdroid/core/ViewState;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public goToPage(IZ)Lorg/ebookdroid/core/ViewState;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public goToPageAndCenter(I)Lorg/ebookdroid/core/ViewState;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final init(Lorg/emdev/ui/progress/IProgressIndicator;)V
    .locals 0

    return-void
.end method

.method public invalidatePageSizes(Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Lorg/ebookdroid/core/Page;)V
    .locals 0

    return-void
.end method

.method public invalidateScroll()V
    .locals 0

    return-void
.end method

.method public isInitialized()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final onDestroy()V
    .locals 0

    return-void
.end method

.method public onLayoutChanged(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onScrollChanged(II)V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public pageUpdated(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/Page;)V
    .locals 0

    return-void
.end method

.method public redrawView()V
    .locals 0

    return-void
.end method

.method public redrawView(Lorg/ebookdroid/core/ViewState;)V
    .locals 0

    return-void
.end method

.method public setAlign(Lorg/ebookdroid/common/settings/types/PageAlign;)V
    .locals 0

    return-void
.end method

.method public show()V
    .locals 0

    return-void
.end method

.method public toggleRenderingEffects()V
    .locals 0

    return-void
.end method

.method public updateAnimationType()V
    .locals 0

    return-void
.end method

.method public updateMemorySettings()V
    .locals 0

    return-void
.end method

.method public verticalConfigScroll(I)V
    .locals 0

    return-void
.end method

.method public zoomChanged(FFZ)V
    .locals 0

    return-void
.end method
