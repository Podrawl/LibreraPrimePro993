.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$33;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4393
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$33;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 4395
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$33;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/TapZoneDialog;->show(Landroid/content/Context;)V

    return-void
.end method
