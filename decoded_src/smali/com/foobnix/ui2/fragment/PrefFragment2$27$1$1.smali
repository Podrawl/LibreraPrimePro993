.class Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1122
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;->this$2:Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1125
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isPrefFormatMode:Z

    .line 1126
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, "pdf, djvu"

    iput-object v1, v0, Lcom/foobnix/model/AppState;->prefScrollMode:Ljava/lang/String;

    .line 1127
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, "epub, mobi, fb2, azw, azw3"

    iput-object v1, v0, Lcom/foobnix/model/AppState;->prefBookMode:Ljava/lang/String;

    .line 1128
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, ""

    iput-object v1, v0, Lcom/foobnix/model/AppState;->prefMusicianMode:Ljava/lang/String;

    .line 1130
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;->this$2:Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$isPrefFormatMode:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isPrefFormatMode:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1131
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;->this$2:Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$prefScrollMode:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->prefScrollMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1132
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;->this$2:Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$prefBookMode:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->prefBookMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1133
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;->this$2:Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$prefMusicianMode:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->prefMusicianMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
