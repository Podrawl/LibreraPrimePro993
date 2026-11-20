.class Lcom/foobnix/pdf/search/view/CloseAppDialog$7;
.super Ljava/lang/Object;
.source "CloseAppDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/view/CloseAppDialog;->showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$c:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$c:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 148
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    .line 149
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->shutdown()V

    if-nez p2, :cond_0

    .line 153
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$c:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityAdnShowInterstial()V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 156
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$c:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance p2, Lcom/foobnix/pdf/search/view/CloseAppDialog$7$1;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$7$1;-><init>(Lcom/foobnix/pdf/search/view/CloseAppDialog$7;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 164
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Apps;->showDesctop(Landroid/content/Context;)V

    return-void

    :cond_2
    const/4 p1, 0x3

    if-ne p2, p1, :cond_3

    .line 167
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$c:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance p2, Lcom/foobnix/pdf/search/view/CloseAppDialog$7$2;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$7$2;-><init>(Lcom/foobnix/pdf/search/view/CloseAppDialog$7;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    :cond_3
    return-void
.end method
