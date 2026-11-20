.class public Lcom/foobnix/pdf/info/widget/ShareDialog;
.super Ljava/lang/Object;
.source "ShareDialog.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dirLongPress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 151
    sget v1, Lcom/foobnix/pdf/info/R$string;->paste:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    sget v1, Lcom/foobnix/pdf/info/R$string;->move:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    sget v1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 156
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/foobnix/pdf/info/widget/ShareDialog$3;

    invoke-direct {v2, p1, p0, p2}, Lcom/foobnix/pdf/info/widget/ShareDialog$3;-><init>(Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 229
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 230
    new-instance p2, Lcom/foobnix/pdf/info/widget/ShareDialog$4;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 236
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 19

    move-object/from16 v2, p0

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 243
    sget v1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {v2, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 244
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 248
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static/range {p1 .. p1}, Lcom/foobnix/pdf/info/ExtUtils;->isNotValidFile(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 249
    sget v1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {v2, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 250
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 253
    :cond_1
    sget-object v1, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v5

    .line 256
    instance-of v8, v2, Lcom/foobnix/ui2/MainTabs2;

    .line 258
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 260
    sget-object v3, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 262
    sget v4, Lcom/foobnix/pdf/info/R$string;->edit:I

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz p4, :cond_7

    .line 270
    instance-of v4, v2, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    if-nez v4, :cond_3

    invoke-virtual/range {p4 .. p4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 271
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u2461 "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    :cond_4
    instance-of v4, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    if-nez v4, :cond_5

    invoke-virtual/range {p4 .. p4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 274
    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u2460 "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 277
    :cond_6
    invoke-virtual/range {p4 .. p4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v4

    if-nez v4, :cond_7

    .line 278
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u24c2 "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    if-eqz v5, :cond_8

    .line 284
    const-string/jumbo v4, "\u2318"

    sget v6, Lcom/foobnix/pdf/info/R$string;->make_text_reflow:I

    invoke-static {v2, v4, v6}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    if-eqz p4, :cond_9

    .line 289
    const-string/jumbo v4, "\u25b6\u25b6"

    sget v6, Lcom/foobnix/pdf/info/R$string;->fast_reading:I

    invoke-static {v2, v4, v6}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    :cond_9
    const-string/jumbo v4, "\u2398"

    sget v6, Lcom/foobnix/pdf/info/R$string;->open_with:I

    invoke-static {v2, v4, v6}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    const-string/jumbo v4, "\u27a5"

    sget v6, Lcom/foobnix/pdf/info/R$string;->send_file:I

    invoke-static {v2, v4, v6}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 298
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v4

    const/4 v6, 0x0

    if-nez v4, :cond_b

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_0

    :cond_a
    move v13, v6

    goto :goto_1

    :cond_b
    :goto_0
    move v13, v0

    .line 300
    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_2

    :cond_c
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->canWrite()Z

    move-result v4

    goto :goto_3

    :cond_d
    :goto_2
    move v4, v0

    .line 301
    :goto_3
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_e

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_e

    move v11, v0

    goto :goto_4

    :cond_e
    move v11, v6

    .line 302
    :goto_4
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v7

    xor-int/lit8 v16, v7, 0x1

    .line 304
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v9

    .line 305
    invoke-virtual {v9}, Lcom/foobnix/model/AppData;->getAllExcluded()Ljava/util/List;

    move-result-object v9

    new-instance v10, Lcom/foobnix/model/SimpleMeta;

    .line 306
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v12}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v9, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    .line 308
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    const-string v10, "profile."

    .line 309
    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_f

    move v9, v6

    goto :goto_5

    :cond_f
    move v9, v4

    :goto_5
    if-eqz v8, :cond_13

    if-eqz v9, :cond_10

    .line 317
    const-string/jumbo v4, "\u2297"

    sget v10, Lcom/foobnix/pdf/info/R$string;->delete:I

    invoke-static {v2, v4, v10}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    if-eqz v11, :cond_11

    .line 321
    const-string/jumbo v4, "\u29c9"

    sget v10, Lcom/foobnix/pdf/info/R$string;->copy:I

    invoke-static {v2, v4, v10}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    if-nez v12, :cond_12

    .line 324
    const-string v4, "-"

    sget v10, Lcom/foobnix/pdf/info/R$string;->remove_from_library:I

    invoke-static {v2, v4, v10}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 326
    :cond_12
    const-string v4, "+"

    sget v10, Lcom/foobnix/pdf/info/R$string;->add_to_library:I

    invoke-static {v2, v4, v10}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_13
    :goto_6
    if-nez v13, :cond_14

    .line 331
    const-string v4, "#"

    sget v10, Lcom/foobnix/pdf/info/R$string;->add_tags:I

    invoke-static {v2, v4, v10}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_14
    sget-boolean v4, Lcom/foobnix/pdf/info/AppsConfig;->isCloudsEnable:Z

    if-eqz v4, :cond_15

    .line 335
    sget v4, Lcom/foobnix/pdf/info/R$string;->upload_to_cloud:I

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    :cond_15
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v10, ".playlist"

    .line 338
    invoke-virtual {v4, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_16

    .line 340
    const-string/jumbo v4, "\ud834\udd1e"

    sget v10, Lcom/foobnix/pdf/info/R$string;->add_to_playlist:I

    invoke-static {v2, v4, v10}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    :cond_16
    sget-boolean v4, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-nez v4, :cond_18

    invoke-static/range {p1 .. p1}, Lcom/foobnix/pdf/info/Clouds;->isLibreraSyncFile(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_17

    goto :goto_7

    :cond_17
    move v15, v6

    goto :goto_8

    :cond_18
    :goto_7
    move v15, v0

    :goto_8
    if-nez v15, :cond_19

    .line 346
    const-string/jumbo v0, "\u21bb"

    sget v4, Lcom/foobnix/pdf/info/R$string;->sync_book:I

    invoke-static {v2, v0, v4}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_19
    if-eqz v8, :cond_1a

    .line 351
    const-string/jumbo v0, "\u21b6"

    sget v4, Lcom/foobnix/pdf/info/R$string;->delete_reading_progress:I

    invoke-static {v2, v0, v4}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1a
    if-nez v7, :cond_1b

    .line 356
    const-string/jumbo v0, "\u24d8"

    sget v4, Lcom/foobnix/pdf/info/R$string;->file_info:I

    invoke-static {v2, v0, v4}, Lcom/foobnix/android/utils/TxtUtils;->iconText(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    :cond_1b
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 360
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    move-object v4, v0

    new-instance v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    move-object/from16 v10, p2

    move/from16 v6, p3

    move-object/from16 v7, p5

    move-object/from16 v18, v1

    move v1, v3

    move-object/from16 v17, v4

    move-object/from16 v3, p1

    move-object/from16 v4, p4

    invoke-direct/range {v0 .. v16}, Lcom/foobnix/pdf/info/widget/ShareDialog$5;-><init>(ZLandroid/app/Activity;Ljava/io/File;Lcom/foobnix/pdf/info/wrapper/DocumentController;ZILjava/lang/Runnable;ZZLjava/lang/Runnable;ZZZZZZ)V

    move-object/from16 v4, v17

    move-object/from16 v1, v18

    invoke-virtual {v4, v1, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 557
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 559
    invoke-static {v2}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    .line 560
    new-instance v1, Lcom/foobnix/pdf/info/widget/ShareDialog$6;

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/info/widget/ShareDialog$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 568
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showAddToCloudDialog(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 578
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 579
    sget v1, Lcom/foobnix/pdf/info/R$string;->upload_to_cloud:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x3

    .line 581
    new-array v1, v1, [Landroidx/core/util/Pair;

    new-instance v2, Landroidx/core/util/Pair;

    sget v3, Lcom/foobnix/pdf/info/R$string;->dropbox:I

    .line 582
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->dropbox:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Landroidx/core/util/Pair;

    sget v3, Lcom/foobnix/pdf/info/R$string;->google_drive:I

    .line 583
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->gdrive:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    new-instance v2, Landroidx/core/util/Pair;

    sget v3, Lcom/foobnix/pdf/info/R$string;->one_drive:I

    .line 584
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->onedrive:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 581
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 587
    new-instance v2, Lcom/foobnix/pdf/info/widget/ShareDialog$7;

    sget v3, Lcom/foobnix/pdf/info/R$layout;->item_dict_line:I

    invoke-direct {v2, p0, v3, v1}, Lcom/foobnix/pdf/info/widget/ShareDialog$7;-><init>(Landroid/content/Context;ILjava/util/List;)V

    new-instance v1, Lcom/foobnix/pdf/info/widget/ShareDialog$8;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/widget/ShareDialog$8;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 665
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showArchive(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 10

    .line 77
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isNotValidFile(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 78
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 83
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 85
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isImageOrEpub(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/foobnix/pdf/info/R$string;->convert_to:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " EPUB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/foobnix/pdf/info/R$string;->convert_to:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " PDF"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->canWrite()Z

    move-result v1

    :goto_0
    move v6, v1

    .line 90
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v8, v1, 0x1

    .line 92
    sget v2, Lcom/foobnix/pdf/info/R$string;->open_with:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    sget v2, Lcom/foobnix/pdf/info/R$string;->send_file:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v6, :cond_3

    .line 96
    sget v2, Lcom/foobnix/pdf/info/R$string;->delete:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    if-nez v1, :cond_4

    .line 100
    sget v1, Lcom/foobnix/pdf/info/R$string;->file_info:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    if-eqz p1, :cond_5

    .line 103
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_5
    sget v1, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    move-object v5, v1

    .line 105
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 106
    sget v2, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v9

    .line 107
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/foobnix/pdf/info/widget/ShareDialog$1;

    move-object v4, p0

    move-object v3, p1

    move-object v7, p2

    invoke-direct/range {v2 .. v8}, Lcom/foobnix/pdf/info/widget/ShareDialog$1;-><init>(Ljava/io/File;Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Z)V

    invoke-virtual {v9, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 130
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showsItemsDialog(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    .line 136
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/foobnix/pdf/info/widget/ShareDialog$2;

    invoke-direct {v1, p0, p2}, Lcom/foobnix/pdf/info/widget/ShareDialog$2;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    .line 138
    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 144
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
