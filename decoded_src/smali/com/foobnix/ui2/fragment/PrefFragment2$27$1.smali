.class Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$27;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$27;

.field final synthetic val$isPrefFormatMode:Landroid/widget/CheckBox;

.field final synthetic val$prefBookMode:Landroid/widget/EditText;

.field final synthetic val$prefMusicianMode:Landroid/widget/EditText;

.field final synthetic val$prefScrollMode:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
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

    .line 1118
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$27;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$isPrefFormatMode:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$prefScrollMode:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$prefBookMode:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->val$prefMusicianMode:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1120
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$27;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$27;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    .line 1121
    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$27;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/PrefFragment2$27;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->ok:I

    .line 1122
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$27$1$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$27$1;)V

    const/4 v3, 0x0

    .line 1120
    invoke-static {p1, v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
