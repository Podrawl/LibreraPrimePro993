.class public Lcom/foobnix/pdf/info/view/HypenPanelHelper;
.super Ljava/lang/Object;
.source "HypenPanelHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 2

    .line 29
    sget v0, Lcom/foobnix/pdf/info/R$id;->showHypenLangPanel:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 30
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 33
    sget v0, Lcom/foobnix/pdf/info/R$id;->hypenLang:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 34
    sget v1, Lcom/foobnix/pdf/info/R$id;->hypenApply:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 36
    sget v1, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 38
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 39
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 41
    new-instance v1, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

    invoke-direct {v1, v0, p1}, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;-><init>(Landroid/widget/TextView;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v0, 0x8

    .line 95
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 96
    new-instance v0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$2;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/HypenPanelHelper$2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
