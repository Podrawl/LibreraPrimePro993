.class public final synthetic Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onResultRecive(I)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->lambda$getContentView$0(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;I)Z

    move-result p1

    return p1
.end method
