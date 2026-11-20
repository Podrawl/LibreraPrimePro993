.class Lcom/foobnix/pdf/info/view/DragingDialogs$41;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPreferences(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILandroid/widget/FrameLayout;)V
    .locals 0

    .line 5131
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$41;->val$anchor:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 1

    .line 5133
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$41;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5134
    sget v0, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    return-object p1
.end method
