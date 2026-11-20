.class public Lcom/foobnix/pdf/info/widget/AddCatalogDialog;
.super Ljava/lang/Object;
.source "AddCatalogDialog.java"


# static fields
.field public static final OPDS:Ljava/lang/String; = "opds"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static showDialog(Landroid/app/Activity;Ljava/lang/Runnable;Lcom/foobnix/opds/Entry;Z)V
    .locals 17

    move-object/from16 v3, p0

    move-object/from16 v0, p2

    .line 121
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v4, Lcom/foobnix/pdf/info/R$layout;->dialog_add_catalog:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 125
    sget v4, Lcom/foobnix/pdf/info/R$id;->url:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 127
    const-string v7, "https://"

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v7

    invoke-interface {v7}, Landroid/text/Editable;->length()I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setSelection(I)V

    move/from16 v7, p3

    .line 130
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 132
    sget v8, Lcom/foobnix/pdf/info/R$id;->name:I

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    .line 133
    sget v9, Lcom/foobnix/pdf/info/R$id;->description:I

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/EditText;

    .line 134
    sget v10, Lcom/foobnix/pdf/info/R$id;->MyProgressBarAdd:I

    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 135
    invoke-virtual {v11}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v10}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    sget v12, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v10, v12}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 136
    sget v10, Lcom/foobnix/pdf/info/R$id;->image:I

    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    .line 137
    sget v12, Lcom/foobnix/pdf/info/R$id;->addAsWEb:I

    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/CheckBox;

    const/16 v13, 0x8

    .line 138
    invoke-virtual {v12, v13}, Landroid/widget/CheckBox;->setVisibility(I)V

    if-eqz v0, :cond_0

    .line 139
    iget-object v5, v0, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    :cond_0
    if-eqz v5, :cond_1

    .line 141
    iget-object v14, v0, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    const-string v15, ";"

    move/from16 v16, v6

    const-string v6, ""

    invoke-virtual {v14, v15, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    const-string v14, ","

    invoke-virtual {v6, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 142
    aget-object v14, v6, v16

    invoke-virtual {v4, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, 0x1

    .line 143
    aget-object v14, v6, v14

    invoke-virtual {v8, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, 0x2

    .line 144
    aget-object v14, v6, v14

    invoke-virtual {v9, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 146
    sget-object v14, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v14}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v14

    const/4 v15, 0x3

    aget-object v6, v6, v15

    invoke-virtual {v14, v6}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 148
    iget-object v6, v0, Lcom/foobnix/opds/Entry;->logo:Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 149
    iget-object v0, v0, Lcom/foobnix/opds/Entry;->logo:Ljava/lang/String;

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 153
    :cond_1
    invoke-virtual {v11, v13}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 154
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 156
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->add_catalog:I

    invoke-virtual {v3, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (OPDS, Calibre)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 159
    sget v0, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$4;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$4;-><init>()V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 166
    sget v0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$5;

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 173
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 174
    new-instance v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$6;

    invoke-direct {v0, v3}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 182
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 184
    new-instance v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$7;

    invoke-direct {v0, v2}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$7;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const/4 v0, -0x1

    .line 202
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v13

    new-instance v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    move-object v1, v9

    move-object v9, v5

    move v5, v7

    move-object v7, v1

    move-object v1, v4

    move-object v6, v8

    move-object v8, v10

    move-object v4, v12

    move-object/from16 v10, p1

    invoke-direct/range {v0 .. v11}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;-><init>(Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/widget/CheckBox;ZLandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/Runnable;Lcom/foobnix/pdf/info/view/MyProgressBar;)V

    invoke-virtual {v13, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static showDialogLogin(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 13

    .line 48
    const-string v0, "showDialogLogin"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 49
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 51
    sget v0, Lcom/foobnix/pdf/info/R$string;->authentication_required:I

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 52
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_add_catalog_login:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 54
    const-string v0, "opds"

    invoke-virtual {p0, v0, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    .line 56
    sget v0, Lcom/foobnix/pdf/info/R$id;->login:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/EditText;

    .line 58
    sget v0, Lcom/foobnix/pdf/info/R$id;->password:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/EditText;

    const/16 v0, 0x80

    .line 59
    invoke-virtual {v7, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 61
    const-string v0, ""

    invoke-interface {v9, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 64
    :try_start_0
    const-string v3, "ttsPAUSE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v3

    aget-object v5, v0, v4

    iput-object v5, v3, Lcom/foobnix/sys/TempHolder;->login:Ljava/lang/String;

    .line 66
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v3

    const/4 v5, 0x1

    aget-object v0, v0, v5

    iput-object v0, v3, Lcom/foobnix/sys/TempHolder;->password:Ljava/lang/String;

    .line 67
    const-string v0, "showDialogLogin GET"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 69
    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 74
    :cond_0
    :goto_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->login:Ljava/lang/String;

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 75
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->password:Ljava/lang/String;

    invoke-virtual {v7, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 78
    sget v0, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance v3, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$1;

    invoke-direct {v3}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$1;-><init>()V

    invoke-virtual {v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 85
    sget v0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v3, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$2;

    invoke-direct {v3}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$2;-><init>()V

    invoke-virtual {v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 92
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 93
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v11

    .line 94
    invoke-virtual {v11}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 95
    invoke-virtual {v11, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v5, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;

    move-object v8, p0

    move-object v10, p1

    move-object v12, p2

    invoke-direct/range {v5 .. v12}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
