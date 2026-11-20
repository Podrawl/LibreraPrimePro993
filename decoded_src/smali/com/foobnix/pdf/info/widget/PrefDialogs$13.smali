.class Lcom/foobnix/pdf/info/widget/PrefDialogs$13;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->imExDialog(Landroid/app/Activity;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onResult:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$pathText:Landroid/widget/TextView;

.field final synthetic val$resSelectId:I

.field final synthetic val$text:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/PrefDialogs;ILandroid/widget/EditText;Landroid/widget/TextView;Lcom/foobnix/android/utils/ResultResponse;)V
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

    .line 520
    iput p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$resSelectId:I

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$text:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$pathText:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$onResult:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 524
    iget p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$resSelectId:I

    sget p2, Lcom/foobnix/pdf/info/R$string;->export_:I

    if-ne p1, p2, :cond_0

    .line 525
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->-$$Nest$sfgetlastPaht()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$text:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 527
    :cond_0
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->-$$Nest$sfgetlastPaht()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$pathText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    :goto_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;->val$onResult:Lcom/foobnix/android/utils/ResultResponse;

    invoke-interface {p2, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
