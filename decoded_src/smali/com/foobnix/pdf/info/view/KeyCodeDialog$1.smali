.class Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;
.super Ljava/lang/Object;
.source "KeyCodeDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/KeyCodeDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$keyNext:Landroid/widget/EditText;

.field final synthetic val$keyPrev:Landroid/widget/EditText;

.field final synthetic val$onClose:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$keyNext:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$keyPrev:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$a:Landroid/app/Activity;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$onClose:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 37
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$keyNext:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/model/AppState;->stringToKyes(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->nextKeys:Ljava/util/List;

    .line 38
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$keyPrev:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/model/AppState;->stringToKyes(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->prevKeys:Ljava/util/List;

    .line 39
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 40
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;->val$onClose:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 41
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
