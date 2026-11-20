.class public Lorg/ebookdroid/ui/viewer/stubs/ViewStub;
.super Ljava/lang/Object;
.source "ViewStub.java"

# interfaces
.implements Lorg/ebookdroid/ui/viewer/IView;


# static fields
.field public static final STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewStub;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Lorg/ebookdroid/ui/viewer/stubs/ViewStub;

    invoke-direct {v0}, Lorg/ebookdroid/ui/viewer/stubs/ViewStub;-><init>()V

    sput-object v0, Lorg/ebookdroid/ui/viewer/stubs/ViewStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewStub;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public continueScroll()V
    .locals 0

    return-void
.end method

.method public forceFinishScroll()V
    .locals 0

    return-void
.end method

.method public getBase(Landroid/graphics/RectF;)Landroid/graphics/PointF;
    .locals 1

    .line 113
    new-instance p1, Landroid/graphics/PointF;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p1
.end method

.method public getBase()Lorg/ebookdroid/ui/viewer/IActivityController;
    .locals 1

    .line 24
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getScrollScaleRatio()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getScrollX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getScrollY()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getScroller()Landroid/widget/Scroller;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getViewRect()Landroid/graphics/RectF;
    .locals 2

    .line 66
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public invalidateScroll()V
    .locals 0

    return-void
.end method

.method public invalidateScroll(FF)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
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

.method public scrollBy(II)V
    .locals 0

    return-void
.end method

.method public scrollTo(II)V
    .locals 0

    return-void
.end method

.method public startFling(FFLandroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public startPageScroll(II)V
    .locals 0

    return-void
.end method

.method public stopScroller()V
    .locals 0

    return-void
.end method
