.class public Lcom/foobnix/pdf/search/menu/MenuBuilderM;
.super Ljava/lang/Object;
.source "MenuBuilderM.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addOrientationMenu(Landroid/view/View;Landroid/app/Activity;Landroid/widget/PopupMenu;)Landroid/widget/PopupMenu;
    .locals 3

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/foobnix/pdf/info/R$string;->orientation:I

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->orientation:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->automatic:I

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 94
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->orientation:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->portrait:I

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 96
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->orientation:I

    if-nez v1, :cond_2

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->landscape:I

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 100
    :cond_2
    :goto_0
    sget v1, Lcom/foobnix/pdf/info/R$string;->automatic:I

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    .line 102
    new-instance v1, Landroid/widget/PopupMenu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    if-eqz p2, :cond_3

    .line 105
    invoke-virtual {p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p0

    .line 106
    new-instance p2, Lcom/foobnix/pdf/search/menu/MenuBuilderM$4;

    invoke-direct {p2, v1}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$4;-><init>(Landroid/widget/PopupMenu;)V

    invoke-interface {p0, p2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 116
    :cond_3
    invoke-virtual {v1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    sget p2, Lcom/foobnix/pdf/info/R$string;->automatic:I

    invoke-interface {p0, p2}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p0

    .line 117
    new-instance p2, Lcom/foobnix/pdf/search/menu/MenuBuilderM$5;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$5;-><init>(Landroid/app/Activity;)V

    invoke-interface {p0, p2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 126
    invoke-virtual {v1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    sget p2, Lcom/foobnix/pdf/info/R$string;->portrait:I

    invoke-interface {p0, p2}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p0

    .line 127
    new-instance p2, Lcom/foobnix/pdf/search/menu/MenuBuilderM$6;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$6;-><init>(Landroid/app/Activity;)V

    invoke-interface {p0, p2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 137
    invoke-virtual {v1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    sget p2, Lcom/foobnix/pdf/info/R$string;->landscape:I

    invoke-interface {p0, p2}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p0

    .line 138
    new-instance p2, Lcom/foobnix/pdf/search/menu/MenuBuilderM$7;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$7;-><init>(Landroid/app/Activity;)V

    invoke-interface {p0, p2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    return-object v1
.end method

.method public static addRotateMenu(Landroid/view/View;Landroid/widget/PopupMenu;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;
    .locals 3

    .line 152
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 153
    sget v1, Lcom/foobnix/pdf/info/R$string;->rotate:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->rotate:I

    if-lez v2, :cond_0

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->rotate:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->rotate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 159
    :cond_0
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    if-eqz p1, :cond_1

    .line 162
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    invoke-interface {p0, v1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p0

    .line 163
    new-instance p1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$8;

    invoke-direct {p1, v0}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$8;-><init>(Landroid/widget/PopupMenu;)V

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 173
    :cond_1
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->rotate_default:I

    invoke-interface {p0, p1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p0

    .line 174
    new-instance p1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$9;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$9;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 184
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    const-string p1, "90\u00b0"

    invoke-interface {p0, p1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p0

    .line 185
    new-instance p1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$10;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$10;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 194
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    const-string p1, "180\u00b0"

    invoke-interface {p0, p1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p0

    .line 195
    new-instance p1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$11;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$11;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 206
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p0

    const-string p1, "270\u00b0"

    invoke-interface {p0, p1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p0

    .line 207
    new-instance p1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$12;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$12;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    return-object v0
.end method

.method public static bookMenu(Landroid/view/View;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;
    .locals 2

    .line 25
    new-instance p2, Landroid/widget/PopupMenu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0, p0}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 27
    invoke-static {p0, p1, p2}, Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addOrientationMenu(Landroid/view/View;Landroid/app/Activity;Landroid/widget/PopupMenu;)Landroid/widget/PopupMenu;

    .line 43
    invoke-virtual {p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->reverse_keys:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p1

    const/4 v0, 0x1

    .line 44
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    .line 45
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isReverseKeys:Z

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 46
    new-instance v1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$1;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$1;-><init>(Landroid/view/MenuItem;)V

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 56
    invoke-virtual {p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->crop_white_borders:I

    invoke-interface {p1, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p1

    .line 57
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    .line 58
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 59
    new-instance v1, Lcom/foobnix/pdf/search/menu/MenuBuilderM$2;

    invoke-direct {v1, p1, p3}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$2;-><init>(Landroid/view/MenuItem;Ljava/lang/Runnable;)V

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 69
    invoke-virtual {p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->invert_colors:I

    invoke-interface {p1, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p1

    .line 70
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    .line 71
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 72
    new-instance v0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;

    invoke-direct {v0, p1, p3}, Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;-><init>(Landroid/view/MenuItem;Ljava/lang/Runnable;)V

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 83
    invoke-static {p0, p2, p3}, Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addRotateMenu(Landroid/view/View;Landroid/widget/PopupMenu;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;

    return-object p2
.end method
