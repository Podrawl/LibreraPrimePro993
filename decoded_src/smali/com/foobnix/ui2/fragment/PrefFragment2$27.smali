.class Lcom/foobnix/ui2/fragment/PrefFragment2$27;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1099
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 1101
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1102
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_custom_reading_modes:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1103
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 1104
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1106
    sget v1, Lcom/foobnix/pdf/info/R$id;->prefScrollMode:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/EditText;

    .line 1107
    sget v1, Lcom/foobnix/pdf/info/R$id;->prefBookMode:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/EditText;

    .line 1108
    sget v1, Lcom/foobnix/pdf/info/R$id;->prefMusicianMode:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/EditText;

    .line 1110
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->prefScrollMode:Ljava/lang/String;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1111
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->prefBookMode:Ljava/lang/String;

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1112
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->prefMusicianMode:Ljava/lang/String;

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1114
    sget v1, Lcom/foobnix/pdf/info/R$id;->isPrefFormatMode:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/CheckBox;

    .line 1115
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isPrefFormatMode:Z

    invoke-virtual {v5, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1117
    sget v1, Lcom/foobnix/pdf/info/R$id;->prefRestore:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;

    move-object v3, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    move-object v8, v5

    move-object v5, v4

    move-object v4, v8

    .line 1118
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1140
    sget v0, Lcom/foobnix/pdf/info/R$string;->save:I

    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1153
    sget v0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$27$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$27$3;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1159
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
