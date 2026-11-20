.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

.field final synthetic val$image:Landroid/widget/ImageView;

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1698
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;->val$line:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;->val$image:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 1700
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->customConfigColors:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;->val$line:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/model/AppState;->customConfigColors:Ljava/lang/String;

    .line 1702
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->val$customsLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;->val$image:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    const/4 p1, 0x1

    return p1
.end method
