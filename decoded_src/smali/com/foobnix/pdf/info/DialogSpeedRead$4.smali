.class Lcom/foobnix/pdf/info/DialogSpeedRead$4;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$textWord:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$textWord:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onLongClick$0(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/MenuItem;)Z
    .locals 1

    .line 99
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 100
    const-string v0, "text/plain"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p2, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 102
    sget p0, Lcom/foobnix/pdf/info/R$string;->share:I

    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$onLongClick$1(Landroid/content/Context;Landroid/widget/TextView;Landroid/view/MenuItem;)Z
    .locals 1

    .line 106
    const-string p2, "clipboard"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    .line 107
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Copied Text"

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 108
    invoke-virtual {p2, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 109
    sget p1, Lcom/foobnix/pdf/info/R$string;->copy_text:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 97
    new-instance p1, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$textWord:Landroid/widget/TextView;

    invoke-direct {p1, v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/view/View;)V

    .line 98
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->share:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_578_share:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$textWord:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$a:Landroid/content/Context;

    new-instance v3, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 105
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->copy:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_614_copy:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$a:Landroid/content/Context;

    iget-object v2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->val$textWord:Landroid/widget/TextView;

    new-instance v3, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 112
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    const/4 p1, 0x1

    return p1
.end method
