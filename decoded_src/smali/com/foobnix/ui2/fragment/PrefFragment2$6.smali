.class Lcom/foobnix/ui2/fragment/PrefFragment2$6;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

.field final synthetic val$ask2:Ljava/lang/Runnable;

.field final synthetic val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$isshowPrefAsMenu:Landroid/widget/CheckBox;

.field final synthetic val$layoutParams:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/widget/CheckBox;Landroid/widget/LinearLayout$LayoutParams;)V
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

    .line 363
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$handler:Landroid/os/Handler;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$ask2:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$isshowPrefAsMenu:Landroid/widget/CheckBox;

    iput-object p6, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 366
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->removeAllViews()V

    .line 367
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->getOrdered()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 372
    sget-boolean v3, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-eqz v3, :cond_0

    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->GoogleDrive2Fragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    if-ne v1, v3, :cond_0

    goto :goto_0

    .line 376
    :cond_0
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v3}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$layout;->item_tab_line:I

    const/4 v5, 0x0

    .line 377
    invoke-virtual {v3, v4, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 378
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    :cond_1
    const/high16 v4, -0x1000000

    .line 379
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 382
    :cond_2
    sget v4, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/UITab;->getName()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(I)V

    .line 383
    sget v4, Lcom/foobnix/pdf/info/R$id;->isVisible:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    .line 384
    invoke-virtual {v4, v2}, Landroid/widget/CheckBox;->setSaveEnabled(Z)V

    .line 385
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible()Z

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 386
    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;

    invoke-direct {v2, p0, v1}, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$6;Lcom/foobnix/pdf/info/wrapper/UITab;)V

    invoke-virtual {v4, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 398
    sget v2, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/UITab;->getIcon()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 400
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/UITab;->getIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 401
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v3, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_0

    .line 404
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_4

    .line 405
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v0, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 406
    sget v1, Lcom/foobnix/pdf/info/R$id;->imageDrag:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 407
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$dragLinearLayout:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v3, v0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setViewDraggable(Landroid/view/View;Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method
