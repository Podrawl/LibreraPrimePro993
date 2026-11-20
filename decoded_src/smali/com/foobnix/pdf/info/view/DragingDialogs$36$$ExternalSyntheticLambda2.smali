.class public final synthetic Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;->f$1:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;->f$1:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v0, v1, p1, p2}, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->lambda$getContentView$2(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
