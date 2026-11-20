.class public final synthetic Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;->f$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;->f$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;->lambda$onItemLongClick$1(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
