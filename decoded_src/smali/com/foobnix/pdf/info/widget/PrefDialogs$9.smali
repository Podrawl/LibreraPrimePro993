.class Lcom/foobnix/pdf/info/widget/PrefDialogs$9;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->migrationDialog(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$from:Landroid/widget/EditText;

.field final synthetic val$to:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 309
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$from:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$to:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$a:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 312
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$from:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 313
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$to:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 315
    new-instance v1, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$9;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 394
    new-array p1, p1, [Ljava/lang/Object;

    invoke-virtual {v1, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->execute([Ljava/lang/Object;)V

    return-void
.end method
