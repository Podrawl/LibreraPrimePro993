.class Lcom/foobnix/pdf/info/view/Dialogs$38;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->getBCView(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actionWrapper:Ljava/lang/Runnable;

.field final synthetic val$brightnesSeek:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$c:Landroid/app/Activity;

.field final synthetic val$contrastSeek:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$isEnableBC:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/CheckBox;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1024
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$c:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$isEnableBC:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$brightnesSeek:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$contrastSeek:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$actionWrapper:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1029
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$38;->val$c:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$38$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/Dialogs$38$1;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$38;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
