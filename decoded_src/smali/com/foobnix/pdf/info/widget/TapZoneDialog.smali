.class public Lcom/foobnix/pdf/info/widget/TapZoneDialog;
.super Ljava/lang/Object;
.source "TapZoneDialog.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .locals 7

    .line 21
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_tap_zone:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x3

    .line 23
    new-array v1, v1, [Ljava/lang/String;

    sget v2, Lcom/foobnix/pdf/info/R$string;->next_page:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    sget v2, Lcom/foobnix/pdf/info/R$string;->previous_page:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget v2, Lcom/foobnix/pdf/info/R$string;->db_do_nothing:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 25
    new-instance v2, Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;

    const v4, 0x1090009

    invoke-direct {v2, p0, v4, v1, v1}, Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;-><init>(Landroid/content/Context;ILjava/util/List;Ljava/util/List;)V

    .line 39
    sget v1, Lcom/foobnix/pdf/info/R$id;->leftSide:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    .line 40
    sget v4, Lcom/foobnix/pdf/info/R$id;->rightSide:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    .line 41
    sget v5, Lcom/foobnix/pdf/info/R$id;->topSide:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Spinner;

    .line 42
    sget v6, Lcom/foobnix/pdf/info/R$id;->bottomSide:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Spinner;

    .line 44
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 45
    invoke-virtual {v4, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 46
    invoke-virtual {v5, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 47
    invoke-virtual {v6, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 49
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->tapZoneLeft:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 50
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->tapZoneRight:I

    invoke-virtual {v4, v2, v3}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 51
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->tapZoneTop:I

    invoke-virtual {v5, v2, v3}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 52
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    invoke-virtual {v6, v2, v3}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 54
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 55
    sget p0, Lcom/foobnix/pdf/info/R$string;->customize_tap_zones:I

    invoke-virtual {v2, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 56
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 58
    sget p0, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;

    invoke-direct {v0, v1, v4, v5, v6}, Lcom/foobnix/pdf/info/widget/TapZoneDialog$2;-><init>(Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/widget/Spinner;)V

    invoke-virtual {v2, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 67
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$3;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/TapZoneDialog$3;-><init>()V

    invoke-virtual {v2, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 73
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
