.class public Lcom/foobnix/pdf/info/widget/PrefDialogs;
.super Ljava/lang/Object;
.source "PrefDialogs.java"


# static fields
.field public static final EXPORT_BACKUP_ZIP:Ljava/lang/String; = "-librera-backup.zip"

.field private static lastPaht:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetlastPaht()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputlastPaht(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static chooseFolderDialog(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 4

    .line 90
    new-instance v0, Lcom/foobnix/pdf/info/presentation/PathAdapter;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/presentation/PathAdapter;-><init>()V

    .line 91
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/JsonDB;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/presentation/PathAdapter;->setPaths(Ljava/util/List;)V

    .line 93
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 94
    sget v2, Lcom/foobnix/pdf/info/R$string;->scan_device_for_new_books:I

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 96
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 98
    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 100
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 102
    sget v2, Lcom/foobnix/pdf/info/R$string;->search:I

    new-instance v3, Lcom/foobnix/pdf/info/widget/PrefDialogs$1;

    invoke-direct {v3, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 109
    sget v2, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v3, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    invoke-direct {v3, p0, p1, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 147
    sget p2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/foobnix/pdf/info/widget/PrefDialogs$3;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$3;-><init>()V

    invoke-virtual {v1, p2, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 153
    new-instance p2, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;

    invoke-direct {p2, v0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;-><init>(Lcom/foobnix/pdf/info/presentation/PathAdapter;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Lcom/foobnix/pdf/info/presentation/PathAdapter;->setOnDeleClick(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 167
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 168
    new-instance p2, Lcom/foobnix/pdf/info/widget/PrefDialogs$5;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$5;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 175
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static exportDialog(Landroidx/fragment/app/FragmentActivity;)V
    .locals 2

    .line 407
    const-string v0, "-librera-backup.zip"

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExportSettingsManager;->getSampleJsonConfigName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 408
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->createFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method private static getLastPath()Ljava/lang/String;
    .locals 2

    .line 82
    :try_start_0
    sget-object v0, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    sput-object v0, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 84
    :catch_0
    const-string v0, "/"

    sput-object v0, Lcom/foobnix/pdf/info/widget/PrefDialogs;->lastPaht:Ljava/lang/String;

    return-object v0
.end method

.method private imExDialog(Landroid/app/Activity;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "I",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 437
    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->isBookSeriviceIsRunning(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x4

    .line 440
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ".json"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, ".txt"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, ".ttf"

    aput-object v4, v0, v1

    const/4 v1, 0x3

    const-string v4, ".otf"

    aput-object v4, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 442
    new-instance v1, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    new-instance v4, Lcom/foobnix/pdf/info/ExtFilter;

    invoke-direct {v4, v0}, Lcom/foobnix/pdf/info/ExtFilter;-><init>(Ljava/util/List;)V

    invoke-direct {v1, p1, v4}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;-><init>(Landroid/content/Context;Ljava/io/FileFilter;)V

    .line 443
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->getLastPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->setCurrentDirectory(Ljava/io/File;)V

    .line 445
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 446
    sget v4, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 448
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 450
    invoke-virtual {v8, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p3, 0x5

    .line 451
    invoke-static {p3}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p3

    .line 452
    invoke-virtual {v8, p3, p3, p3, p3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 453
    invoke-virtual {v8}, Landroid/widget/EditText;->setSingleLine()V

    .line 454
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 455
    sget v4, Lcom/foobnix/pdf/info/R$string;->export_:I

    if-ne p2, v4, :cond_1

    .line 456
    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    goto :goto_0

    .line 458
    :cond_1
    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 461
    :goto_0
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 462
    new-instance v4, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->getLastPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    invoke-virtual {v9, p3, p3, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 464
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v9, p3, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 p3, 0x41800000    # 16.0f

    .line 465
    invoke-virtual {v9, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 466
    invoke-virtual {v9}, Landroid/widget/TextView;->setSingleLine()V

    .line 467
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 469
    new-instance p3, Landroid/widget/ListView;

    invoke-direct {p3, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x3e8

    .line 470
    invoke-virtual {p3, v3}, Landroid/widget/ListView;->setMinimumHeight(I)V

    const/16 v3, 0x258

    .line 471
    invoke-virtual {p3, v3}, Landroid/widget/ListView;->setMinimumWidth(I)V

    .line 472
    invoke-virtual {p3, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 473
    new-instance v3, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;

    invoke-direct {v3, p0, v1, v9, p3}, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs;Lcom/foobnix/pdf/info/presentation/BrowserAdapter;Landroid/widget/TextView;Landroid/widget/ListView;)V

    invoke-virtual {p3, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 489
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$layout;->frame_layout:I

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 491
    new-instance v3, Landroid/widget/TableLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/TableLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v3}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 492
    new-instance v3, Landroid/widget/TableLayout$LayoutParams;

    const/4 v4, 0x0

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/TableLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 495
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_21_home:I

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 496
    invoke-static {v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 497
    new-instance p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;

    invoke-direct {p1, p0, v1, v9, p3}, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs;Lcom/foobnix/pdf/info/presentation/BrowserAdapter;Landroid/widget/TextView;Landroid/widget/ListView;)V

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 514
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 515
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 516
    invoke-virtual {v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 517
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 518
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 520
    new-instance v5, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;

    move-object v6, p0

    move v7, p2

    move-object v10, p4

    invoke-direct/range {v5 .. v10}, Lcom/foobnix/pdf/info/widget/PrefDialogs$13;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs;ILandroid/widget/EditText;Landroid/widget/TextView;Lcom/foobnix/android/utils/ResultResponse;)V

    invoke-virtual {v0, v7, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 533
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/info/widget/PrefDialogs$14;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$14;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 540
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 541
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static importDialog(Landroidx/fragment/app/FragmentActivity;)V
    .locals 2

    .line 179
    const-string v0, "-librera-backup.zip"

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExportSettingsManager;->getSampleJsonConfigName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 181
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method public static isBookSeriviceIsRunning(Landroid/app/Activity;)Z
    .locals 2

    .line 230
    sget-boolean v0, Lcom/foobnix/ui2/BooksService;->isRunning:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 231
    sget v0, Lcom/foobnix/pdf/info/R$string;->please_wait_books_are_being_processed_:I

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public static migrationDialog(Landroidx/fragment/app/FragmentActivity;)V
    .locals 10

    .line 239
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 240
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 241
    sget v1, Lcom/foobnix/android/utils/Dips;->DP_5:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_5:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_5:I

    sget v4, Lcom/foobnix/android/utils/Dips;->DP_5:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 244
    const-string v1, "-----------------------"

    const/high16 v2, -0x10000

    invoke-static {p0, v1, v2}, Lcom/foobnix/android/utils/UI;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    sget v3, Lcom/foobnix/pdf/info/R$string;->please_backup1:I

    invoke-virtual {p0, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3, v2}, Lcom/foobnix/android/utils/UI;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    invoke-static {p0, v1, v2}, Lcom/foobnix/android/utils/UI;->text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 250
    sget v2, Lcom/foobnix/android/utils/Dips;->DP_150:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setWidth(I)V

    .line 251
    const-string v2, "/storage/XXXX-AAAA/"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 252
    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    .line 255
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 256
    sget v3, Lcom/foobnix/android/utils/Dips;->DP_150:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setWidth(I)V

    .line 257
    const-string v3, "/storage/XXXX-BBBB/"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 258
    invoke-virtual {v2}, Landroid/widget/EditText;->setSingleLine()V

    .line 260
    sget v3, Lcom/foobnix/pdf/info/R$string;->old_path:I

    invoke-virtual {p0, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/foobnix/android/utils/UI;->bText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 263
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/foobnix/model/AppData;->getAllRecentSimple()Ljava/util/List;

    move-result-object v3

    .line 264
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 266
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    const-string v7, "/"

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/foobnix/model/SimpleMeta;

    .line 267
    iget-object v5, v5, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    const/16 v8, 0xf

    .line 268
    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_0

    .line 270
    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 271
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 275
    :cond_1
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 276
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 277
    invoke-static {p0, v4}, Lcom/foobnix/android/utils/UI;->uText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 278
    new-instance v8, Lcom/foobnix/pdf/info/widget/PrefDialogs$7;

    invoke-direct {v8, v1, v4}, Lcom/foobnix/pdf/info/widget/PrefDialogs$7;-><init>(Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 288
    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    sget v3, Lcom/foobnix/pdf/info/R$string;->new_path:I

    invoke-virtual {p0, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/foobnix/android/utils/UI;->bText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getAllExternalStorages(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .line 291
    const-string v4, "internal-storage:"

    invoke-interface {v3, v6, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 292
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 293
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 294
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 295
    invoke-static {p0, v4}, Lcom/foobnix/android/utils/UI;->uText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 296
    new-instance v6, Lcom/foobnix/pdf/info/widget/PrefDialogs$8;

    invoke-direct {v6, v2, v4}, Lcom/foobnix/pdf/info/widget/PrefDialogs$8;-><init>(Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 305
    :cond_5
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    sget v3, Lcom/foobnix/pdf/info/R$string;->start_migration:I

    invoke-virtual {p0, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/foobnix/android/utils/UI;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 309
    new-instance v4, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;

    invoke-direct {v4, v1, v2, p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    const-string v1, ""

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/UI;->text(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showViewDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/AlertDialog;

    return-void
.end method

.method public static selectFileDialog(Landroid/content/Context;Ljava/util/List;Ljava/io/File;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 546
    new-instance v3, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    new-instance v0, Lcom/foobnix/pdf/info/ExtFilter;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/ExtFilter;-><init>(Ljava/util/List;)V

    invoke-direct {v3, p0, v0}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;-><init>(Landroid/content/Context;Ljava/io/FileFilter;)V

    .line 547
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 548
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 549
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 550
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->setCurrentDirectory(Ljava/io/File;)V

    goto :goto_0

    .line 552
    :cond_0
    invoke-virtual {v3, p2}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->setCurrentDirectory(Ljava/io/File;)V

    .line 555
    :goto_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 556
    sget v1, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 558
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 560
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x5

    .line 561
    invoke-static {v2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v2

    .line 562
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 563
    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    .line 564
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v4, 0x1

    .line 565
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 567
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 568
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 569
    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 570
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, p2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 p2, 0x41800000    # 16.0f

    .line 571
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 572
    invoke-virtual {v5}, Landroid/widget/TextView;->setSingleLine()V

    .line 573
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 575
    new-instance p2, Landroid/widget/ListView;

    invoke-direct {p2, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x3e8

    .line 576
    invoke-virtual {p2, v2}, Landroid/widget/ListView;->setMinimumHeight(I)V

    const/16 v2, 0x258

    .line 577
    invoke-virtual {p2, v2}, Landroid/widget/ListView;->setMinimumWidth(I)V

    .line 578
    invoke-virtual {p2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 579
    new-instance v2, Lcom/foobnix/pdf/info/widget/PrefDialogs$15;

    invoke-direct {v2, v3, v5, p2, v1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$15;-><init>(Lcom/foobnix/pdf/info/presentation/BrowserAdapter;Landroid/widget/TextView;Landroid/widget/ListView;Landroid/widget/EditText;)V

    invoke-virtual {p2, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 594
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v4, Lcom/foobnix/pdf/info/R$layout;->frame_layout:I

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 596
    new-instance v2, Landroid/widget/TableLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v2, v6, v6, v4}, Landroid/widget/TableLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v2}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    new-instance v2, Landroid/widget/TableLayout$LayoutParams;

    const/4 v4, 0x0

    invoke-direct {v2, v6, v6, v4}, Landroid/widget/TableLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 600
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 601
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 602
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 604
    sget p2, Lcom/foobnix/pdf/info/R$string;->select:I

    new-instance v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$16;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$16;-><init>()V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 610
    sget p2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$17;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$17;-><init>()V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 616
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    .line 617
    invoke-virtual {v5}, Landroid/app/AlertDialog;->show()V

    const/4 p1, -0x1

    .line 618
    invoke-virtual {v5, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;

    move-object v2, p0

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;-><init>(Landroid/widget/EditText;Landroid/content/Context;Lcom/foobnix/pdf/info/presentation/BrowserAdapter;Lcom/foobnix/android/utils/ResultResponse;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
