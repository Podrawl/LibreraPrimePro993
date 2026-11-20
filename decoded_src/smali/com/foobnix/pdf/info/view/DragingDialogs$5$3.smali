.class Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$5;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$add:Landroid/widget/TextView;

.field final synthetic val$isEnableTextReplacement:Landroid/widget/CheckBox;

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Landroid/app/Activity;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/widget/TextView;Ljava/util/List;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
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
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 366
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$add:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$items:Ljava/util/List;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$isEnableTextReplacement:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 369
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 370
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 372
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 373
    sget v2, Lcom/foobnix/android/utils/Dips;->DP_120:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setWidth(I)V

    .line 374
    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    .line 375
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 377
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 378
    const-string v3, "->"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    sget v4, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-virtual {v3, v4, v0, v5, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setPadding(IIII)V

    .line 381
    new-instance v3, Landroid/widget/EditText;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 382
    sget v4, Lcom/foobnix/android/utils/Dips;->DP_120:I

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setWidth(I)V

    .line 383
    invoke-virtual {v3}, Landroid/widget/EditText;->setSingleLine()V

    .line 384
    const-string v4, "_"

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 386
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 387
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 388
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 389
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v2, p1, v4}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;I)V

    .line 391
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$add:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 392
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/model/SimpleMeta;

    .line 393
    iget-object v4, p1, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object p1, p1, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-virtual {v3, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 397
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v2, p1, Lcom/foobnix/model/AppState;->isEnableTextReplacement:Z

    .line 398
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$isEnableTextReplacement:Landroid/widget/CheckBox;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 399
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;->val$add:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-void
.end method
