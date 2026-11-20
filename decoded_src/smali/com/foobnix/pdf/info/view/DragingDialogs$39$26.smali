.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

.field final synthetic val$alignConst:Ljava/util/Map;

.field final synthetic val$emptyLine:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$fontParagraph:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$fontWeight:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$fontsFolder:Landroid/widget/TextView;

.field final synthetic val$lineHeight:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$linkColorDay:Lcom/foobnix/pdf/info/view/CustomColorView;

.field final synthetic val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

.field final synthetic val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$paragraphHeight:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$textAlign:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/Map;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomColorView;Lcom/foobnix/pdf/info/view/CustomColorView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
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

    .line 5064
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontsFolder:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$textAlign:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$alignConst:Ljava/util/Map;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontWeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$lineHeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$paragraphHeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontParagraph:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p9, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p10, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p11, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p12, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p13, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$emptyLine:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p14, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$linkColorDay:Lcom/foobnix/pdf/info/view/CustomColorView;

    iput-object p15, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5067
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    .line 5068
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;)V

    .line 5067
    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
