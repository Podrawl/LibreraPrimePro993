.class public Lcom/foobnix/pdf/search/view/CloseAppDialog;
.super Ljava/lang/Object;
.source "CloseAppDialog.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkLongPress(Landroid/content/Context;Landroid/view/KeyEvent;)Z
    .locals 0

    .line 37
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    if-nez p0, :cond_0

    .line 39
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result p0

    :cond_0
    const/4 p1, 0x4

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static show(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 11

    .line 48
    new-instance v0, Lcom/foobnix/pdf/search/view/CloseAppDialog$1;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/search/view/CloseAppDialog$1;-><init>(Ljava/lang/Runnable;)V

    .line 56
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isShowCloseAppDialog:Z

    if-nez p1, :cond_0

    .line 57
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 61
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_exit:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 65
    sget v2, Lcom/foobnix/pdf/info/R$id;->onAsk:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 66
    sget v3, Lcom/foobnix/pdf/info/R$id;->onRateUs:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 67
    sget v5, Lcom/foobnix/pdf/info/R$id;->topLayout:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 68
    sget v6, Lcom/foobnix/pdf/info/R$id;->onClose:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 69
    sget v7, Lcom/foobnix/pdf/info/R$id;->dialogTitle:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 71
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-wide v9, v9, Lcom/foobnix/model/AppState;->installationDate:J

    sub-long/2addr v7, v9

    .line 73
    sget v9, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v5, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 75
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u2605\u2605\u2605\u2605\u2605"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/model/AppState;->isShowRateUsOnExit:Z

    if-eqz v9, :cond_1

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v9, v7, v8}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v7

    const-wide/16 v9, 0x1

    cmp-long v7, v7, v9

    if-lez v7, :cond_1

    const/4 v4, 0x1

    :cond_1
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 80
    new-instance v4, Lcom/foobnix/pdf/search/view/CloseAppDialog$2;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    new-instance v2, Lcom/foobnix/pdf/search/view/CloseAppDialog$3;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$3;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 97
    new-instance p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$4;

    invoke-direct {p0, v5}, Lcom/foobnix/pdf/search/view/CloseAppDialog$4;-><init>(Landroid/view/View;)V

    invoke-virtual {v6, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 108
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v1, Lcom/foobnix/pdf/search/view/CloseAppDialog$5;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/view/CloseAppDialog$5;-><init>()V

    invoke-virtual {p1, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 116
    sget p0, Lcom/foobnix/pdf/info/R$string;->yes:I

    new-instance v1, Lcom/foobnix/pdf/search/view/CloseAppDialog$6;

    invoke-direct {v1, v0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 125
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 3

    .line 130
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    if-nez p2, :cond_0

    if-eqz p0, :cond_1

    .line 133
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 138
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 139
    sget v1, Lcom/foobnix/pdf/info/R$string;->close_book:I

    invoke-virtual {p2, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    sget v1, Lcom/foobnix/pdf/info/R$string;->go_to_the_library:I

    invoke-virtual {p2, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    sget v1, Lcom/foobnix/pdf/info/R$string;->hide_app:I

    invoke-virtual {p2, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    sget v1, Lcom/foobnix/pdf/info/R$string;->exit_application:I

    invoke-virtual {p2, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    new-instance v1, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;

    invoke-direct {v1, p2, p0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;)V

    .line 180
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-eqz p2, :cond_2

    :cond_1
    return-void

    :cond_2
    if-nez p1, :cond_3

    .line 185
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    invoke-virtual {p1, p0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 198
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/search/view/CloseAppDialog$8;

    invoke-direct {p2}, Lcom/foobnix/pdf/search/view/CloseAppDialog$8;-><init>()V

    invoke-virtual {p1, p0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 205
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 207
    :cond_3
    new-instance p2, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/4 p0, 0x0

    .line 208
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-ge p0, p1, :cond_4

    .line 210
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v2, Lcom/foobnix/pdf/search/view/CloseAppDialog$9;

    invoke-direct {v2, v1, p0}, Lcom/foobnix/pdf/search/view/CloseAppDialog$9;-><init>(Landroid/content/DialogInterface$OnClickListener;I)V

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 219
    :cond_4
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
