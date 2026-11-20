.class Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

.field final synthetic val$proxyEnable:Landroid/widget/CheckBox;

.field final synthetic val$proxyPassword:Landroid/widget/EditText;

.field final synthetic val$proxyPort:Landroid/widget/EditText;

.field final synthetic val$proxyServer:Landroid/widget/EditText;

.field final synthetic val$proxyUser:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 423
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyEnable:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyServer:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyPort:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyUser:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyPassword:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 427
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyEnable:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->proxyEnable:Z

    .line 428
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyServer:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->proxyServer:Ljava/lang/String;

    const/4 p1, 0x0

    .line 431
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyPort:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p2, Lcom/foobnix/model/AppState;->proxyPort:I

    .line 432
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->proxyPort:I

    const v0, 0xffff

    if-lt p2, v0, :cond_0

    .line 433
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iput p1, p2, Lcom/foobnix/model/AppState;->proxyPort:I

    .line 434
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyUser:Landroid/widget/EditText;

    const-string v0, "0"

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 437
    :catch_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iput p1, p2, Lcom/foobnix/model/AppState;->proxyPort:I

    .line 440
    :cond_0
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyUser:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->proxyUser:Ljava/lang/String;

    .line 441
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyPassword:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->proxyPassword:Ljava/lang/String;

    .line 443
    invoke-static {}, Lcom/foobnix/opds/OPDS;->buildProxy()V

    .line 445
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 446
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$3;->val$proxyServer:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void
.end method
