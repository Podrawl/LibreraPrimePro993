.class Lcom/foobnix/pdf/info/view/DragingDialogs$1;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->sample(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 195
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 3

    .line 197
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    .line 198
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_tts:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
