.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->onPostExecute(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method public static synthetic $r8$lambda$6qHXp8DsIkkSC2O-zANLh9q3Yus(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->lambda$onClick$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;Landroid/widget/EditText;)V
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

    .line 1061
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Ljava/lang/String;)V
    .locals 2

    .line 1070
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->finish()V

    .line 1071
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "password"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1072
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1065
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1066
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1067
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1069
    new-instance p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;Ljava/lang/String;)V

    .line 1074
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-eqz p2, :cond_0

    .line 1075
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p2, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    return-void

    .line 1077
    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1081
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-nez p1, :cond_2

    .line 1082
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->finish()V

    return-void

    .line 1084
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    return-void
.end method
