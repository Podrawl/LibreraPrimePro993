.class public Lcom/foobnix/pdf/info/view/KeyCodeDialog;
.super Ljava/lang/Object;
.source "KeyCodeDialog.java"


# direct methods
.method static bridge synthetic -$$Nest$minit(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/info/view/KeyCodeDialog;->init(Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 10

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 23
    sget v1, Lcom/foobnix/pdf/info/R$string;->press_any_key:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 24
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->key_dialog:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 25
    sget v2, Lcom/foobnix/pdf/info/R$id;->keyNext:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/EditText;

    .line 26
    sget v2, Lcom/foobnix/pdf/info/R$id;->keyPrev:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/EditText;

    .line 27
    sget v2, Lcom/foobnix/pdf/info/R$id;->textKey:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 28
    sget v3, Lcom/foobnix/pdf/info/R$id;->onDefaults:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/widget/Button;

    .line 30
    invoke-direct {p0, v5, v6}, Lcom/foobnix/pdf/info/view/KeyCodeDialog;->init(Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 32
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 34
    sget v1, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v3, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;

    move-object v4, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/pdf/info/view/KeyCodeDialog$1;-><init>(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 46
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/info/view/KeyCodeDialog$2;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/KeyCodeDialog$2;-><init>(Lcom/foobnix/pdf/info/view/KeyCodeDialog;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 53
    new-instance p1, Lcom/foobnix/pdf/info/view/KeyCodeDialog$3;

    invoke-direct {p1, p0, v2}, Lcom/foobnix/pdf/info/view/KeyCodeDialog$3;-><init>(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 71
    new-instance p1, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;

    invoke-direct {p1, p0, v5, v6}, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;-><init>(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v9, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private init(Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 1

    .line 87
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nextKeys:Ljava/util/List;

    invoke-static {v0}, Lcom/foobnix/model/AppState;->keyToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 88
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->prevKeys:Ljava/util/List;

    invoke-static {v0}, Lcom/foobnix/model/AppState;->keyToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 91
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
