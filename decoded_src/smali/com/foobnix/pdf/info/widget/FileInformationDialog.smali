.class public Lcom/foobnix/pdf/info/widget/FileInformationDialog;
.super Ljava/lang/Object;
.source "FileInformationDialog.java"


# static fields
.field static infoDialog:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dialogDelete(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 4

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_1

    .line 634
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 635
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 636
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 638
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    const/4 v3, 0x0

    .line 640
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 644
    :cond_1
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/foobnix/pdf/info/R$string;->do_you_want_to_delete_this_file_:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;

    invoke-direct {v2, p1, p0, p2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;-><init>(Ljava/io/File;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const p0, 0x1040013

    .line 645
    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog$23;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$23;-><init>()V

    const/high16 p2, 0x1040000

    .line 675
    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 680
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :goto_1
    return-void
.end method

.method private static editMeta(Lcom/foobnix/dao2/FileMeta;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 548
    new-instance v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p0, p3}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda3;-><init>(Landroid/widget/TextView;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$editMeta$2(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;)Z
    .locals 3

    .line 553
    :try_start_0
    new-instance v0, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    invoke-direct {v0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    .line 554
    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 556
    invoke-interface {v0, p1, p3}, Lorg/ebookdroid/core/codec/CodecDocument;->setMeta(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->saveAnnotations(Ljava/lang/String;)V

    .line 558
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 560
    :cond_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    invoke-static {p0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->update(Lcom/foobnix/dao2/FileMeta;)V
    :try_end_0
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordRequiredException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 563
    :catch_0
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_password_required:I

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$editMeta$3(Landroid/widget/TextView;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/view/View;)V
    .locals 3

    .line 548
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->edit:I

    .line 549
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 550
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 551
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p2, p0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/widget/TextView;)V

    const/4 p0, 0x1

    .line 548
    invoke-static {p3, p0, v0, v1, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method

.method static synthetic lambda$showFileInfoDialog$0(Lcom/foobnix/dao2/FileMeta;Landroid/view/View;)V
    .locals 0

    .line 439
    invoke-static {p0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 440
    sget-object p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showFileInfoDialog$1(Landroid/app/Activity;Ljava/io/File;Landroid/view/View;)V
    .locals 0

    .line 447
    sget-object p2, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    if-eqz p2, :cond_0

    .line 448
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p2, 0x0

    .line 449
    sput-object p2, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    .line 451
    :cond_0
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

    return-void
.end method

.method public static showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x1

    .line 95
    invoke-static {p0, p1, p2, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public static showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V
    .locals 26

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 100
    invoke-static {v1}, Lcom/foobnix/pdf/info/ADS;->hideAdsTemp(Landroid/app/Activity;)V

    .line 102
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 103
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v4

    .line 105
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v0, v5}, [Ljava/lang/Object;

    move-result-object v0

    const-string v5, "FileMeta-State"

    invoke-static {v5, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v5, 0x0

    if-eqz p3, :cond_0

    .line 107
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    new-instance v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;

    new-instance v6, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;

    invoke-direct {v6, v1, v2, v3}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$1;-><init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1, v6, v4}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;-><init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;Lcom/foobnix/dao2/FileMeta;)V

    new-array v1, v5, [Ljava/lang/Object;

    .line 119
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;->execute([Ljava/lang/Object;)V

    return-void

    .line 124
    :cond_0
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v7, Lcom/foobnix/pdf/info/R$layout;->dialog_file_info:I

    const/4 v8, 0x0

    .line 127
    invoke-virtual {v0, v7, v8, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 129
    sget v0, Lcom/foobnix/pdf/info/R$id;->cloudImage:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 130
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/foobnix/pdf/info/Clouds;->showHideCloudImage(Landroid/widget/ImageView;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 133
    sget v9, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_545_cloud_upload:I

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 134
    invoke-static {v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 135
    new-instance v9, Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;

    invoke-direct {v9, v1, v4}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$3;-><init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$id;->title:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/TextView;

    .line 145
    sget v0, Lcom/foobnix/pdf/info/R$id;->author:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/widget/TextView;

    .line 146
    sget v0, Lcom/foobnix/pdf/info/R$id;->year:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 148
    sget v11, Lcom/foobnix/pdf/info/R$id;->bookmarks:I

    invoke-virtual {v7, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 149
    sget v12, Lcom/foobnix/pdf/info/R$id;->bookmarksSection:I

    invoke-virtual {v7, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 151
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 153
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    :cond_2
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, ""

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getYear()Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v15}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    sget v0, Lcom/foobnix/pdf/info/R$id;->path:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 159
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    sget-boolean v13, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    const-string v15, "\n"

    if-eqz v13, :cond_3

    .line 161
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v4}, Lcom/foobnix/android/utils/LOG;->ojectAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    :cond_3
    sget v0, Lcom/foobnix/pdf/info/R$id;->date:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getDateTxt()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    sget v0, Lcom/foobnix/pdf/info/R$id;->info:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getExt()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    sget v0, Lcom/foobnix/pdf/info/R$id;->publisher:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPublisher()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    sget v0, Lcom/foobnix/pdf/info/R$id;->isbn:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getIsbn()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_4

    .line 171
    sget v0, Lcom/foobnix/pdf/info/R$id;->size:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 172
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSizeTxt()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, " ("

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, ")"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 171
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 174
    :cond_4
    sget v0, Lcom/foobnix/pdf/info/R$id;->size:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSizeTxt()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    :goto_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->mimeType:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->getMimeType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    sget v0, Lcom/foobnix/pdf/info/R$id;->hypenLang:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 180
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getLang()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getLanuageByCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getLang()Ljava/lang/String;

    move-result-object v8

    const/16 v13, 0x8

    if-nez v8, :cond_5

    .line 182
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    .line 185
    :cond_5
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    .line 186
    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 187
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 188
    sget v5, Lcom/foobnix/pdf/info/R$string;->fast_bookmark:I

    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 189
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v17

    if-eqz v17, :cond_7

    .line 190
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_7

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/foobnix/model/AppBookmark;

    .line 191
    invoke-virtual/range {v18 .. v18}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    .line 192
    invoke-virtual/range {v18 .. v18}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    const/16 v13, 0x8

    goto :goto_1

    .line 197
    :cond_7
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15, v14}, Lcom/foobnix/android/utils/TxtUtils;->replaceLast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v5, 0x8

    .line 199
    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 202
    :cond_8
    new-instance v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$4;

    invoke-direct {v0, v11}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$4;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    sget v0, Lcom/foobnix/pdf/info/R$id;->metaInfo:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 211
    sget v0, Lcom/foobnix/pdf/info/R$id;->expand:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 212
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/ui2/FileMetaCore;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 213
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    new-instance v8, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;

    invoke-direct {v8, v5, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$5;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 225
    new-instance v8, Lcom/foobnix/pdf/info/widget/FileInformationDialog$6;

    invoke-direct {v8, v5, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$6;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v0

    .line 236
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v8

    const/4 v11, 0x3

    const/4 v12, 0x1

    if-eqz v8, :cond_a

    .line 237
    const-string v8, ","

    invoke-virtual {v0, v8, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 238
    sget v8, Lcom/foobnix/pdf/info/R$id;->metaSeries:I

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 240
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSIndex()Ljava/lang/Integer;

    move-result-object v13

    if-eqz v13, :cond_9

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSIndex()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    if-lez v13, :cond_9

    .line 241
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSIndex()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 244
    :cond_9
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 246
    invoke-virtual {v13}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, " "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES_INDEX:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v0, v8, v13, v12}, Lcom/foobnix/ui2/AppDB;->searchBy(Ljava/lang/String;Lcom/foobnix/ui2/AppDB$SORT_BY;Z)Ljava/util/List;

    move-result-object v0

    .line 248
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-le v8, v12, :cond_b

    .line 250
    sget v8, Lcom/foobnix/pdf/info/R$id;->recycleViewSeries:I

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v13, 0x0

    .line 251
    invoke-virtual {v8, v13}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 253
    new-instance v15, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v15, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v15, v13}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 255
    invoke-virtual {v8, v15}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 257
    new-instance v13, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {v13}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    .line 258
    iput v11, v13, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 259
    invoke-virtual {v13, v12}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setAdapterType(I)V

    .line 260
    invoke-virtual {v13}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v15

    .line 261
    invoke-interface {v15, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 262
    invoke-virtual {v8, v13}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 264
    invoke-static {v1, v13}, Lcom/foobnix/ui2/adapter/DefaultListeners;->bindAdapter(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 265
    new-instance v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$7;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$7;-><init>()V

    invoke-virtual {v13, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    goto :goto_2

    .line 275
    :cond_a
    sget v0, Lcom/foobnix/pdf/info/R$id;->metaSeries:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 276
    sget v0, Lcom/foobnix/pdf/info/R$id;->metaSeriesID:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 279
    :cond_b
    :goto_2
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getGenre()Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 281
    sget v8, Lcom/foobnix/pdf/info/R$id;->metaGenre:I

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 282
    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 285
    :cond_c
    sget v0, Lcom/foobnix/pdf/info/R$id;->metaGenre:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 286
    sget v0, Lcom/foobnix/pdf/info/R$id;->metaGenreID:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 289
    :goto_3
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getKeyword()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 290
    sget v0, Lcom/foobnix/pdf/info/R$id;->keywordList:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 291
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getKeyword()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showKeys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 293
    :cond_d
    sget v0, Lcom/foobnix/pdf/info/R$id;->keywordID:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 294
    sget v0, Lcom/foobnix/pdf/info/R$id;->keywordList:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 297
    :goto_4
    new-instance v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;

    invoke-direct {v0, v4, v7}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$8;-><init>(Lcom/foobnix/dao2/FileMeta;Landroid/view/View;)V

    .line 315
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 317
    sget v8, Lcom/foobnix/pdf/info/R$id;->addTags:I

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v13, Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;

    invoke-direct {v13, v1, v4, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$9;-><init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Ljava/lang/Runnable;)V

    .line 318
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 332
    sget v0, Lcom/foobnix/pdf/info/R$id;->metaTags:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 333
    sget v8, Lcom/foobnix/pdf/info/R$id;->metaTagsInfo:I

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const/16 v13, 0x8

    .line 334
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 335
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 336
    sget-object v13, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v13

    const-string v15, "info:Author"

    move/from16 v17, v12

    const-string v12, "info:Title"

    const/16 v18, 0x2

    if-nez v13, :cond_f

    sget-object v13, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    move/from16 v20, v11

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_e

    goto :goto_5

    :cond_e
    move-object/from16 v23, v5

    move-object/from16 v21, v6

    move-object/from16 v25, v9

    goto/16 :goto_a

    :cond_f
    move/from16 v20, v11

    :goto_5
    const/4 v13, 0x0

    .line 337
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 338
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 340
    new-instance v0, Ljava/util/ArrayList;

    const/16 v11, 0xa

    new-array v11, v11, [Ljava/lang/String;

    aput-object v12, v11, v13

    aput-object v15, v11, v17

    const-string v13, "info:Subject"

    aput-object v13, v11, v18

    const-string v13, "info:Keywords"

    aput-object v13, v11, v20

    const/4 v13, 0x4

    const-string v21, "info:Creator"

    aput-object v21, v11, v13

    const/4 v13, 0x5

    const-string v21, "info:Producer"

    aput-object v21, v11, v13

    const/4 v13, 0x6

    const-string v21, "info:CreationDate"

    aput-object v21, v11, v13

    const/4 v13, 0x7

    const-string v21, "info:ModDate"

    aput-object v21, v11, v13

    const-string v13, "info:Edition"

    const/16 v19, 0x8

    aput-object v13, v11, v19

    const/16 v13, 0x9

    const-string v21, "info:Trapped"

    aput-object v21, v11, v13

    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-direct {v0, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 355
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v14}, Lcom/foobnix/sys/ImageExtractor;->singleCodecContext(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v11

    .line 357
    sget-object v13, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    move-object/from16 v21, v6

    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 358
    invoke-interface {v11}, Lorg/ebookdroid/core/codec/CodecDocument;->getMetaKeys()Ljava/util/List;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 361
    :cond_10
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 362
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 v22, v0

    const-string v0, "<br>"

    if-eqz v13, :cond_12

    :try_start_2
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v23, v5

    .line 363
    :try_start_3
    invoke-interface {v11, v13}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 365
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v24

    if-eqz v24, :cond_11

    move-object/from16 v24, v11

    .line 366
    const-string v11, "info:"

    invoke-virtual {v13, v11, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    .line 367
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v25, v9

    :try_start_4
    const-string v9, "<b>"

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, ": </b>"

    .line 368
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 369
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 370
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_11
    move-object/from16 v25, v9

    move-object/from16 v24, v11

    :goto_7
    move-object/from16 v0, v22

    move-object/from16 v5, v23

    move-object/from16 v11, v24

    move-object/from16 v9, v25

    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_8

    :cond_12
    move-object/from16 v23, v5

    move-object/from16 v25, v9

    move-object/from16 v24, v11

    .line 373
    invoke-interface/range {v24 .. v24}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 375
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0, v14}, Lcom/foobnix/android/utils/TxtUtils;->replaceLast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x0

    .line 376
    invoke-static {v0, v13}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_a

    :catch_1
    move-exception v0

    goto :goto_9

    :catch_2
    move-exception v0

    move-object/from16 v23, v5

    goto :goto_8

    :catch_3
    move-exception v0

    move-object/from16 v23, v5

    move-object/from16 v21, v6

    :goto_8
    move-object/from16 v25, v9

    :goto_9
    const/4 v13, 0x0

    .line 379
    new-array v5, v13, [Ljava/lang/Object;

    invoke-static {v0, v5}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 384
    :goto_a
    sget v0, Lcom/foobnix/pdf/info/R$id;->convertFile:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 385
    new-instance v5, Lcom/foobnix/pdf/info/widget/FileInformationDialog$10;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$10;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 391
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget v6, Lcom/foobnix/pdf/info/R$string;->convert_to:I

    invoke-virtual {v1, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " EPUB"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isImageOrEpub(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_13

    const/16 v5, 0x8

    goto :goto_b

    :cond_13
    const/4 v5, 0x0

    :goto_b
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    const/16 v8, 0x8

    .line 393
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 395
    sget v0, Lcom/foobnix/pdf/info/R$id;->openWith:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v5, Lcom/foobnix/pdf/info/widget/FileInformationDialog$11;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$11;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    .line 396
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 408
    sget v0, Lcom/foobnix/pdf/info/R$id;->sendFile:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v5, Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$12;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    .line 409
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    sget v0, Lcom/foobnix/pdf/info/R$id;->delete:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v3, :cond_14

    const/16 v8, 0x8

    .line 423
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 425
    :cond_14
    new-instance v5, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;

    invoke-direct {v5, v1, v2, v3}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$13;-><init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    sget v0, Lcom/foobnix/pdf/info/R$id;->onUpdateMeta:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    .line 438
    new-instance v3, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda1;

    invoke-direct {v3, v4}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    sget v0, Lcom/foobnix/pdf/info/R$id;->openFile:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 446
    new-instance v3, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 455
    sget v3, Lcom/foobnix/pdf/info/R$id;->image:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const/4 v5, -0x1

    .line 456
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 457
    invoke-virtual {v3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenMinWH()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 459
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v1, v5, v6}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v5

    .line 460
    invoke-virtual {v5, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 462
    new-instance v5, Lcom/foobnix/pdf/info/widget/FileInformationDialog$14;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$14;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 471
    sget v3, Lcom/foobnix/pdf/info/R$id;->starIcon:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 473
    new-instance v5, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;

    invoke-direct {v5, v1, v4, v3}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$15;-><init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Landroid/widget/ImageView;)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 489
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v5

    if-eqz v5, :cond_16

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_15

    goto :goto_c

    .line 492
    :cond_15
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_d

    .line 490
    :cond_16
    :goto_c
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 495
    :goto_d
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v5

    invoke-static {v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 497
    sget v3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v3}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 499
    sget v0, Lcom/foobnix/pdf/info/R$id;->editTitle:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 500
    sget v3, Lcom/foobnix/pdf/info/R$id;->editAuthor:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 501
    sget v5, Lcom/foobnix/pdf/info/R$id;->editAnnotation:I

    invoke-virtual {v7, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    move/from16 v6, v20

    .line 502
    new-array v8, v6, [Landroid/view/View;

    const/16 v16, 0x0

    aput-object v0, v8, v16

    aput-object v3, v8, v17

    aput-object v5, v8, v18

    invoke-static {v8}, Lcom/foobnix/android/utils/Views;->gone([Landroid/view/View;)V

    .line 504
    sget-object v8, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 505
    new-array v6, v6, [Landroid/view/View;

    aput-object v0, v6, v16

    aput-object v3, v6, v17

    aput-object v5, v6, v18

    invoke-static {v6}, Lcom/foobnix/android/utils/Views;->visible([Landroid/view/View;)V

    .line 507
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 508
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 509
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 507
    invoke-static {v0, v6}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 510
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 511
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 512
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 510
    invoke-static {v3, v6}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 513
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 514
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 515
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 513
    invoke-static {v5, v6}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 517
    invoke-static {v4, v3, v10, v15}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->editMeta(Lcom/foobnix/dao2/FileMeta;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    move-object/from16 v3, v25

    .line 518
    invoke-static {v4, v0, v3, v12}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->editMeta(Lcom/foobnix/dao2/FileMeta;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 519
    const-string v0, "info:Annotation"

    move-object/from16 v3, v23

    invoke-static {v4, v5, v3, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->editMeta(Lcom/foobnix/dao2/FileMeta;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_17
    move-object/from16 v3, v21

    .line 522
    invoke-virtual {v3, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 524
    sget v0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v4, Lcom/foobnix/pdf/info/widget/FileInformationDialog$16;

    invoke-direct {v4}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$16;-><init>()V

    invoke-virtual {v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 530
    sget v0, Lcom/foobnix/pdf/info/R$string;->read_a_book:I

    new-instance v4, Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$17;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 536
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    .line 537
    new-instance v2, Lcom/foobnix/pdf/info/widget/FileInformationDialog$18;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$18;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 544
    sget-object v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showImage(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 7

    .line 570
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 571
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 572
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 573
    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 574
    new-instance v2, Lcom/foobnix/pdf/info/widget/FileInformationDialog$19;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$19;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 579
    new-instance v2, Lcom/foobnix/pdf/info/view/ScaledImageView;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/ScaledImageView;-><init>(Landroid/content/Context;)V

    const/4 p0, -0x1

    .line 580
    invoke-virtual {v2, p0}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setBackgroundColor(I)V

    .line 581
    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setAdjustViewBounds(Z)V

    .line 582
    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setCropToPadding(Z)V

    .line 584
    new-instance p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$20;

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$20;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, p0}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 594
    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/ScaledImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    .line 595
    invoke-virtual {p0, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 597
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 598
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p1

    int-to-double v3, p1

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v3, v5

    double-to-int p1, v3

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    int-to-double v3, v1

    mul-double/2addr v3, v5

    double-to-int v1, v3

    invoke-direct {p0, p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 599
    invoke-virtual {v0, v2, p0}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showImageHttpPath(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    .line 604
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 605
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 606
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 607
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 608
    new-instance v1, Lcom/foobnix/pdf/info/widget/FileInformationDialog$21;

    invoke-direct {v1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$21;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 613
    new-instance v1, Lcom/foobnix/pdf/info/view/ScaledImageView;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/ScaledImageView;-><init>(Landroid/content/Context;)V

    .line 614
    new-instance p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$22;

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$22;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 621
    sget-object p0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    .line 622
    invoke-virtual {p0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 624
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 625
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p1

    int-to-double v2, p1

    const-wide v4, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v2, v4

    double-to-int p1, v2

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, v4

    double-to-int v2, v2

    invoke-direct {p0, p1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 626
    invoke-virtual {v0, v1, p0}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showKeys(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 79
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    const-string p0, ""

    return-object p0

    .line 82
    :cond_0
    const-string v0, "[,;]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 84
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 85
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 86
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->firstUppercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 89
    :cond_2
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 91
    const-string p0, "\n"

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/TxtUtils;->joinList(Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static update(Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 684
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 685
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 687
    sget v0, Lcom/foobnix/ui2/FileMetaCore;->STATE_NONE:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/dao2/FileMeta;->setState(Ljava/lang/Integer;)V

    .line 688
    invoke-static {p0}, Lcom/foobnix/ui2/FileMetaCore;->reUpdateIfNeed(Lcom/foobnix/dao2/FileMeta;)V

    .line 690
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 691
    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/AppDB;->save(Lcom/foobnix/dao2/FileMeta;)V

    .line 693
    sget p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 694
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 695
    invoke-virtual {p0, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
