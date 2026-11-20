.class Lcom/foobnix/pdf/info/view/DragingPopup$5;
.super Ljava/lang/Object;
.source "DragingPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingPopup;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 286
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$5;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup$5;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingPopup;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->setAnchor(Landroid/view/View;)V

    .line 291
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$5;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingPopup;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
