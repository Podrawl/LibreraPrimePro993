.class public Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;
.super Ljava/lang/Object;
.source "MessagePageXY.java"


# static fields
.field public static TYPE_HIDE:I = 0x2

.field public static TYPE_SELECT_TEXT:I = 0x0

.field public static TYPE_SHOW:I = 0x1


# instance fields
.field private final page:I

.field private type:I

.field private final x:F

.field private final x1:F

.field private final y:F

.field private final y1:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(I)V
    .locals 7

    const/high16 v5, -0x40800000    # -1.0f

    const/high16 v6, -0x40800000    # -1.0f

    const/4 v2, -0x1

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, -0x40800000    # -1.0f

    move-object v0, p0

    move v1, p1

    .line 16
    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(IIFFFF)V

    return-void
.end method

.method public constructor <init>(IIFFFF)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->type:I

    .line 22
    iput p2, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->page:I

    .line 24
    iput p3, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->x:F

    .line 25
    iput p4, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->y:F

    .line 27
    iput p5, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->x1:F

    .line 28
    iput p6, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->y1:F

    .line 30
    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "MessagePageXY"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getPage()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->page:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->type:I

    return v0
.end method

.method public getX()F
    .locals 1

    .line 38
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->x:F

    return v0
.end method

.method public getX1()F
    .locals 1

    .line 46
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->x1:F

    return v0
.end method

.method public getY()F
    .locals 1

    .line 42
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->y:F

    return v0
.end method

.method public getY1()F
    .locals 1

    .line 50
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->y1:F

    return v0
.end method
