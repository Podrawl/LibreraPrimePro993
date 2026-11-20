.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;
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

.field final synthetic val$audioManager:Landroid/media/AudioManager;

.field final synthetic val$seekBarPitch:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$seekVolume:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$textEngine:Landroid/widget/TextView;

.field final synthetic val$ttsLang:Landroid/widget/TextView;

.field final synthetic val$ttsSentecesDivs:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Landroid/media/AudioManager;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1051
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$seekBarPitch:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$seekVolume:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$audioManager:Landroid/media/AudioManager;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$textEngine:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$ttsLang:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$ttsSentecesDivs:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1054
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    .line 1055
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;)V

    .line 1054
    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
