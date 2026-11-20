.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

.field final synthetic val$downloadFonts:Landroid/view/View;

.field final synthetic val$textFontName:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/view/View;Landroid/widget/TextView;)V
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

    .line 5430
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;->val$downloadFonts:Landroid/view/View;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;->val$textFontName:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5432
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;->val$downloadFonts:Landroid/view/View;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;->val$textFontName:Landroid/widget/TextView;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/FontExtractor;->showDownloadFontsDialog(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method
