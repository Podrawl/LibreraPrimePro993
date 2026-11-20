.class Lcom/foobnix/pdf/info/ExtUtils$2;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$horizontal:Landroid/widget/TextView;

.field final synthetic val$horizontalEdit:Landroid/widget/EditText;

.field final synthetic val$music:Landroid/widget/TextView;

.field final synthetic val$musicEdit:Landroid/widget/EditText;

.field final synthetic val$vertical:Landroid/widget/TextView;

.field final synthetic val$verticalEdit:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 818
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$verticalEdit:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$horizontalEdit:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$musicEdit:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$vertical:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$horizontal:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$music:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 820
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$c:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->mode_vertical:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    .line 821
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$c:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->mode_horizontally:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    .line 822
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$c:Landroid/content/Context;

    sget v1, Lcom/foobnix/pdf/info/R$string;->mode_musician:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    .line 824
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$verticalEdit:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 825
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$horizontalEdit:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 826
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$musicEdit:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 828
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$vertical:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 829
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$horizontal:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 830
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$music:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 832
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$2;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    const/4 p1, 0x1

    return p1
.end method
