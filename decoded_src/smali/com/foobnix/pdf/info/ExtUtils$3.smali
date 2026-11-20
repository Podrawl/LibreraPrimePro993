.class Lcom/foobnix/pdf/info/ExtUtils$3;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field isEdit:Z

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$editNames:Landroid/widget/TextView;

.field final synthetic val$horizontal:Landroid/widget/TextView;

.field final synthetic val$horizontalEdit:Landroid/widget/EditText;

.field final synthetic val$music:Landroid/widget/TextView;

.field final synthetic val$musicEdit:Landroid/widget/EditText;

.field final synthetic val$vertical:Landroid/widget/TextView;

.field final synthetic val$verticalEdit:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 838
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$verticalEdit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontalEdit:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$musicEdit:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$c:Landroid/content/Context;

    iput-object p5, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$editNames:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$vertical:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontal:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$music:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 839
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->isEdit:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 843
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$verticalEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 844
    iget-object v1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontalEdit:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 845
    iget-object v2, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$musicEdit:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 847
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    .line 848
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$verticalEdit:Landroid/widget/EditText;

    invoke-virtual {p1, v5}, Landroid/widget/EditText;->setSelected(Z)V

    .line 849
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$c:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 852
    :cond_0
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 853
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontalEdit:Landroid/widget/EditText;

    invoke-virtual {p1, v5}, Landroid/widget/EditText;->setSelected(Z)V

    .line 854
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$c:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 857
    :cond_1
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 858
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$musicEdit:Landroid/widget/EditText;

    invoke-virtual {p1, v5}, Landroid/widget/EditText;->setSelected(Z)V

    .line 859
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$c:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 863
    :cond_2
    iget-boolean v3, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->isEdit:Z

    const/4 v6, 0x2

    const/4 v7, 0x3

    if-eqz v3, :cond_3

    .line 864
    iget-object v3, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$editNames:Landroid/widget/TextView;

    sget v8, Lcom/foobnix/pdf/info/R$string;->save:I

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(I)V

    .line 865
    new-array v3, v7, [Landroid/view/View;

    iget-object v8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$verticalEdit:Landroid/widget/EditText;

    aput-object v8, v3, v4

    iget-object v8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontalEdit:Landroid/widget/EditText;

    aput-object v8, v3, v5

    iget-object v8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$musicEdit:Landroid/widget/EditText;

    aput-object v8, v3, v6

    invoke-static {v3}, Lcom/foobnix/android/utils/Views;->visible([Landroid/view/View;)V

    .line 866
    new-array v3, v7, [Landroid/view/View;

    iget-object v7, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$vertical:Landroid/widget/TextView;

    aput-object v7, v3, v4

    iget-object v4, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontal:Landroid/widget/TextView;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$music:Landroid/widget/TextView;

    aput-object v4, v3, v6

    invoke-static {v3}, Lcom/foobnix/android/utils/Views;->gone([Landroid/view/View;)V

    .line 868
    iget-object v3, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$c:Landroid/content/Context;

    invoke-static {v3}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    goto :goto_0

    .line 870
    :cond_3
    iget-object v3, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$editNames:Landroid/widget/TextView;

    sget v8, Lcom/foobnix/pdf/info/R$string;->edit:I

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(I)V

    .line 871
    new-array v3, v7, [Landroid/view/View;

    iget-object v8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$vertical:Landroid/widget/TextView;

    aput-object v8, v3, v4

    iget-object v8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontal:Landroid/widget/TextView;

    aput-object v8, v3, v5

    iget-object v8, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$music:Landroid/widget/TextView;

    aput-object v8, v3, v6

    invoke-static {v3}, Lcom/foobnix/android/utils/Views;->visible([Landroid/view/View;)V

    .line 872
    new-array v3, v7, [Landroid/view/View;

    iget-object v7, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$verticalEdit:Landroid/widget/EditText;

    aput-object v7, v3, v4

    iget-object v4, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontalEdit:Landroid/widget/EditText;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$musicEdit:Landroid/widget/EditText;

    aput-object v4, v3, v6

    invoke-static {v3}, Lcom/foobnix/android/utils/Views;->gone([Landroid/view/View;)V

    .line 875
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iput-object v0, v3, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    .line 876
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object v1, v0, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    .line 877
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object v2, v0, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    .line 879
    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 881
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$verticalEdit:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 882
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontalEdit:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 883
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$musicEdit:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 885
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$vertical:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 886
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$horizontal:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 887
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$music:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 889
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->val$editNames:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 890
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->isEdit:Z

    xor-int/2addr p1, v5

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/ExtUtils$3;->isEdit:Z

    return-void
.end method
