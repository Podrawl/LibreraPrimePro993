.class Lcom/foobnix/pdf/info/view/DragingPopup$2;
.super Ljava/lang/Object;
.source "DragingPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V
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

    .line 98
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$2;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 102
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$2;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->closeDialog()V

    return-void
.end method
