.class Lcom/foobnix/pdf/info/view/Dialogs$2;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->replaceTTSDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 211
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 212
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 215
    sget v2, Lcom/foobnix/android/utils/Dips;->DP_200:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setWidth(I)V

    .line 216
    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    .line 217
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 220
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 221
    const-string v3, "-"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    sget v4, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-virtual {v3, v4, v0, v5, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setPadding(IIII)V

    .line 225
    new-instance v0, Landroid/widget/EditText;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 226
    sget v3, Lcom/foobnix/android/utils/Dips;->DP_120:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setWidth(I)V

    .line 227
    invoke-virtual {v0}, Landroid/widget/EditText;->setSingleLine()V

    .line 228
    const-string v3, "_"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 230
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$2;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {v0, p1, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    return-void
.end method
