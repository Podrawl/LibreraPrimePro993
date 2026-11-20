.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$20;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1135
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$20;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1137
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$20;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showTTSDebug(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void
.end method
