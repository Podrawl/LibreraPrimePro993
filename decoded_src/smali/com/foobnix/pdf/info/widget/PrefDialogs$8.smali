.class Lcom/foobnix/pdf/info/widget/PrefDialogs$8;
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
.field final synthetic val$s1:Ljava/lang/String;

.field final synthetic val$to:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 296
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$8;->val$to:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$8;->val$s1:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 299
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$8;->val$to:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$8;->val$s1:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
