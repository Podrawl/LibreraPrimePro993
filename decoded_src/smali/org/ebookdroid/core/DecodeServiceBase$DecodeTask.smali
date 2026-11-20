.class Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DecodeTask"
.end annotation


# instance fields
.field final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final id:J

.field final node:Lorg/ebookdroid/core/PageTreeNode;

.field final pageNumber:I

.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field final viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 957
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    const/4 v0, 0x2

    .line 958
    invoke-direct {p0, p1, v0}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    .line 950
    sget-object p1, Lorg/ebookdroid/core/DecodeServiceBase;->TASK_ID_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->id:J

    .line 951
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 959
    iget-object p1, p3, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    iput p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->pageNumber:I

    .line 960
    iput-object p2, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 961
    iput-object p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 974
    :cond_0
    instance-of v1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 975
    check-cast p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    .line 976
    iget v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->pageNumber:I

    iget v3, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->pageNumber:I

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, v1, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v3, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v3, v3, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    cmpl-float v1, v1, v3

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget v1, v1, Lorg/ebookdroid/core/ViewState;->zoom:F

    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget p1, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    cmpl-float p1, v1, p1

    if-nez p1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method public run()V
    .locals 1

    .line 966
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v0, p0}, Lorg/ebookdroid/core/DecodeServiceBase;->performDecode(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 983
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DecodeTask[id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 986
    iget-wide v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 987
    const-string v1, ", target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 988
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 989
    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 990
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, v1, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 991
    const-string v1, ", z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 992
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget v1, v1, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 994
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 995
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
