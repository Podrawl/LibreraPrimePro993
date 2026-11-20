.class public Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;,
        Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;
    }
.end annotation


# static fields
.field private static infoView1:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$sfgetinfoView1()Landroid/widget/TextView;
    .locals 1

    sget-object v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->infoView1:Landroid/widget/TextView;

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDialogView(Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;
    .locals 13

    .line 92
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_multy_search:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    .line 94
    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    .line 96
    sget v1, Lcom/foobnix/pdf/info/R$id;->editPath:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 97
    sget v2, Lcom/foobnix/pdf/info/R$id;->buttonPath:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 99
    sget v3, Lcom/foobnix/pdf/info/R$id;->editSearchText:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    .line 100
    sget v3, Lcom/foobnix/pdf/info/R$id;->searchStart:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 101
    sget v4, Lcom/foobnix/pdf/info/R$id;->searchStop:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/widget/Button;

    .line 103
    sget v4, Lcom/foobnix/pdf/info/R$id;->infoView1:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    sput-object v4, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->infoView1:Landroid/widget/TextView;

    .line 104
    sget v4, Lcom/foobnix/pdf/info/R$id;->listView:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ListView;

    .line 106
    sget v6, Lcom/foobnix/pdf/info/R$id;->searchInTheSubfolders:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Landroid/widget/CheckBox;

    .line 107
    sget v6, Lcom/foobnix/pdf/info/R$id;->searchInLibreryResult:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Landroid/widget/CheckBox;

    .line 108
    new-instance v6, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;

    invoke-direct {v6, v9, v1, v2}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$$ExternalSyntheticLambda0;-><init>(Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/Button;)V

    invoke-virtual {v10, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 122
    new-instance v11, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->res:Ljava/util/List;

    const v7, 0x1090003

    invoke-direct {v11, p0, v7, v6, p0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$2;-><init>(Landroid/content/Context;ILjava/util/List;Landroidx/fragment/app/FragmentActivity;)V

    .line 143
    invoke-virtual {v4, v11}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 145
    new-instance v4, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;

    invoke-direct {v4, p0, v1}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/widget/EditText;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 165
    new-instance v8, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$4;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v8, v1, v11}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$4;-><init>(Landroid/os/Looper;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    .line 173
    new-instance v7, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$5;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$5;-><init>(Landroid/os/Looper;)V

    .line 181
    new-instance v4, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;

    move-object v6, p0

    invoke-direct/range {v4 .. v11}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;-><init>(Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;Landroid/os/Handler;Landroid/os/Handler;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    new-instance p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$7;

    invoke-direct {p0, v3}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$7;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v5, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 224
    new-instance p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$8;

    invoke-direct {p0, v3}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$8;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v5, p0}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 236
    new-instance p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$9;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$9;-><init>()V

    invoke-virtual {v12, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    sget-object p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->infoView1:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->res:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 247
    invoke-virtual {v11}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    return-object v0
.end method

.method static synthetic lambda$getDialogView$0(Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p4, :cond_0

    const/16 p3, 0x8

    .line 111
    invoke-virtual {p0, p3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 112
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setVisibility(I)V

    .line 113
    invoke-virtual {p2, p3}, Landroid/widget/Button;->setVisibility(I)V

    return-void

    :cond_0
    const/4 p3, 0x0

    .line 115
    invoke-virtual {p0, p3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 116
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setVisibility(I)V

    .line 117
    invoke-virtual {p2, p3}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public static searchInThePDF(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)I
    .locals 10

    .line 347
    const-string v0, "searchInThePDF"

    const/4 v1, -0x1

    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 351
    sget-object v3, Lcom/foobnix/ext/CacheZipUtils;->cacheLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 352
    sput-object p1, Lcom/foobnix/pdf/info/view/DragingDialogs;->lastSearchText:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :try_start_1
    new-instance v3, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$10;

    invoke-direct {v3}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$10;-><init>()V

    .line 362
    new-instance v4, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    const-string v5, ""

    invoke-direct {v4, v3, v2, p0, v5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    .line 365
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 367
    :try_start_2
    sget-object p0, Lcom/foobnix/ext/CacheZipUtils;->cacheLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 370
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p0

    iget-boolean p0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    if-nez p0, :cond_0

    .line 372
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 374
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;->recycle()V

    return v1

    .line 378
    :cond_0
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result p0

    .line 379
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v5

    iput p0, v5, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->currentPagesCount:I

    .line 382
    const-string v5, "pageCount"

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->currentPagesCount:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move v5, v2

    move v6, v5

    :goto_0
    if-ge v5, p0, :cond_4

    .line 385
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    if-nez v7, :cond_1

    .line 386
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 387
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;->recycle()V

    return v1

    .line 390
    :cond_1
    invoke-interface {v4, v5}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v7

    .line 392
    invoke-interface {v7}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    move-result-object v8

    .line 394
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    add-int/lit8 v6, v6, 0x1

    const/4 v9, 0x5

    if-lt v6, v9, :cond_2

    .line 397
    const-string p0, "Page is empty"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_1

    .line 403
    :cond_2
    invoke-interface {v7}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    .line 406
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v7

    iput v5, v7, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->currentPage:I

    .line 407
    invoke-virtual {p2, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 409
    invoke-virtual {v8, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 410
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 411
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;->recycle()V

    return v5

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 418
    :cond_4
    :goto_1
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 419
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;->recycle()V

    .line 422
    invoke-static {}, Ljava/lang/System;->gc()V

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 367
    sget-object p1, Lcom/foobnix/ext/CacheZipUtils;->cacheLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 368
    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p0

    .line 424
    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_2
    return v1
.end method

.method public static show(Landroidx/fragment/app/FragmentActivity;)V
    .locals 2

    .line 76
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    :goto_0
    iput-object v1, v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    .line 77
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 78
    sget v1, Lcom/foobnix/pdf/info/R$string;->search_for_text_in_multiple_documents:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 79
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->getDialogView(Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 p0, 0x0

    .line 80
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 81
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$1;

    invoke-direct {v1}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$1;-><init>()V

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 88
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
