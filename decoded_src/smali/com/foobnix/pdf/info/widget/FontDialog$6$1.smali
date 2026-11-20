.class Lcom/foobnix/pdf/info/widget/FontDialog$6$1;
.super Ljava/lang/Object;
.source "FontDialog.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FontDialog$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/FontDialog$6;

.field final synthetic val$format:Ljava/lang/String;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/FontDialog$6;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 184
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;->this$0:Lcom/foobnix/pdf/info/widget/FontDialog$6;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;->val$format:Ljava/lang/String;

    iput p3, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 188
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;->this$0:Lcom/foobnix/pdf/info/widget/FontDialog$6;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/FontDialog$6;->val$capitalLetterSize:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;->val$format:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;->val$j:I

    iput v0, p1, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterSize:I

    const/4 p1, 0x0

    return p1
.end method
