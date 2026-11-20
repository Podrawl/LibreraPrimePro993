.class Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$27;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isPrefFormatMode:Landroid/widget/CheckBox;

.field final synthetic val$prefBookMode:Landroid/widget/EditText;

.field final synthetic val$prefMusicianMode:Landroid/widget/EditText;

.field final synthetic val$prefScrollMode:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;)V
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

    .line 1140
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefScrollMode:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$isPrefFormatMode:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefBookMode:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefMusicianMode:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1143
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefScrollMode:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 1144
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$isPrefFormatMode:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isPrefFormatMode:Z

    .line 1145
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefScrollMode:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 1146
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->prefScrollMode:Ljava/lang/String;

    .line 1147
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefBookMode:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 1148
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->prefBookMode:Ljava/lang/String;

    .line 1149
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$2;->val$prefMusicianMode:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 1150
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->prefMusicianMode:Ljava/lang/String;

    return-void
.end method
