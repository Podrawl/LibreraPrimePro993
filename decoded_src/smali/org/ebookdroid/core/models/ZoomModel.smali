.class public Lorg/ebookdroid/core/models/ZoomModel;
.super Lorg/emdev/utils/listeners/ListenerProxy;
.source "ZoomModel.java"


# static fields
.field public static final GOOD_ZOOM:F = 1.0f

.field public static final MAX_ZOOM:F = 32.0f

.field public static final MIN_ZOOM:F = 0.5f

.field private static ZOOM_ROUND_FACTOR:I


# instance fields
.field private currentZoom:F

.field private initialZoom:F

.field private isCommited:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    .line 23
    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Lorg/ebookdroid/core/events/ZoomListener;

    aput-object v2, v0, v1

    invoke-direct {p0, v0}, Lorg/emdev/utils/listeners/ListenerProxy;-><init>([Ljava/lang/Class;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 17
    iput v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->initialZoom:F

    .line 18
    iput v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    return-void
.end method


# virtual methods
.method adjust(F)F
    .locals 2

    .line 77
    sget v0, Lorg/ebookdroid/core/models/ZoomModel;->ZOOM_ROUND_FACTOR:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    invoke-static {p1, v0}, Lorg/emdev/utils/MathUtils;->round(FF)F

    move-result p1

    :goto_0
    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {p1, v0, v1}, Lorg/emdev/utils/MathUtils;->adjust(FFF)F

    move-result p1

    return p1
.end method

.method public commit()V
    .locals 4

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->isCommited:Z

    .line 71
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/ZoomModel;->getListener()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/events/ZoomListener;

    iget v2, p0, Lorg/ebookdroid/core/models/ZoomModel;->initialZoom:F

    iget v3, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    invoke-interface {v1, v2, v3, v0}, Lorg/ebookdroid/core/events/ZoomListener;->zoomChanged(FFZ)V

    .line 72
    iget v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    iput v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->initialZoom:F

    return-void
.end method

.method public getZoom()F
    .locals 1

    .line 65
    iget v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    return v0
.end method

.method public initZoom(F)V
    .locals 1

    .line 27
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->adjust(F)F

    move-result v0

    iput v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    iput v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->initialZoom:F

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->isCommited:Z

    .line 29
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "init-zoom"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public scaleAndCommitZoom(F)V
    .locals 1

    .line 61
    iget v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    mul-float/2addr v0, p1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    return-void
.end method

.method public scaleZoom(F)V
    .locals 1

    .line 57
    iget v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    mul-float/2addr v0, p1

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    return-void
.end method

.method public setZoom(F)V
    .locals 3

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    .line 34
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->adjust(F)F

    move-result p1

    .line 35
    iget v1, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    cmpl-float v2, p1, v1

    if-eqz v2, :cond_0

    .line 37
    iput-boolean v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->isCommited:Z

    .line 38
    iput p1, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    .line 39
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/ZoomModel;->getListener()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/events/ZoomListener;

    invoke-interface {v2, v1, p1, v0}, Lorg/ebookdroid/core/events/ZoomListener;->zoomChanged(FFZ)V

    :cond_0
    return-void
.end method

.method public setZoom(FZ)V
    .locals 2

    .line 44
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->adjust(F)F

    move-result p1

    .line 45
    iget v0, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    cmpl-float v1, p1, v0

    if-eqz v1, :cond_0

    .line 47
    iput-boolean p2, p0, Lorg/ebookdroid/core/models/ZoomModel;->isCommited:Z

    .line 48
    iput p1, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    .line 49
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/ZoomModel;->getListener()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/events/ZoomListener;

    invoke-interface {v1, v0, p1, p2}, Lorg/ebookdroid/core/events/ZoomListener;->zoomChanged(FFZ)V

    if-eqz p2, :cond_0

    .line 51
    iget p1, p0, Lorg/ebookdroid/core/models/ZoomModel;->currentZoom:F

    iput p1, p0, Lorg/ebookdroid/core/models/ZoomModel;->initialZoom:F

    :cond_0
    return-void
.end method
