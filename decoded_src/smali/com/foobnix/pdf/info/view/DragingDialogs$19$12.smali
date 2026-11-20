.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2165
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->val$sp:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2167
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0, v1}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->show(Landroid/app/Activity;ZLjava/lang/Runnable;Z)Landroid/app/AlertDialog;

    return-void
.end method
