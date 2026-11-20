.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1602
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1606
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowBookmarks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    return-void
.end method
