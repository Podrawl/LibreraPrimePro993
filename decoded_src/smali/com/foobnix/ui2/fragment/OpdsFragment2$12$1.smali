.class Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

.field final synthetic val$proxyPort:Landroid/widget/EditText;

.field final synthetic val$proxyServer:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 375
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyServer:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyEnable:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyPort:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    if-eqz p2, :cond_2

    .line 380
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyServer:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 381
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyServer:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 382
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyEnable:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 383
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 384
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyPort:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyPort:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 385
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyPort:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 386
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->val$proxyEnable:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 387
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method
