.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$19$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5420
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 5422
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;->val$textFontName:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->displayFontName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method
