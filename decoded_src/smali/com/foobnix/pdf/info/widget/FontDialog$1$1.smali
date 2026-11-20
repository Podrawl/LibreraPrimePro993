.class Lcom/foobnix/pdf/info/widget/FontDialog$1$1;
.super Ljava/lang/Object;
.source "FontDialog.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FontDialog$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/FontDialog$1;

.field final synthetic val$fontPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/FontDialog$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1$1;->this$0:Lcom/foobnix/pdf/info/widget/FontDialog$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1$1;->val$fontPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 51
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1$1;->this$0:Lcom/foobnix/pdf/info/widget/FontDialog$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/FontDialog$1;->val$spinner:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1$1;->val$fontPath:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/FontDialog;->-$$Nest$smupdateTextTag(Landroid/widget/TextView;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
