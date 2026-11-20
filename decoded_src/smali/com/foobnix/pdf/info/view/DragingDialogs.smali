.class public Lcom/foobnix/pdf/info/view/DragingDialogs;
.super Ljava/lang/Object;
.source "DragingDialogs.java"


# static fields
.field public static final EDIT_COLORS_PANEL:Ljava/lang/String; = "editColorsPanel"

.field public static final PREF_HEIGHT:I = 0x230

.field public static final PREF_WIDTH:I = 0x14a

.field static lastSearchText:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dialogAddBookmarksLong(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 2743
    :cond_0
    invoke-static {p1}, Lcom/foobnix/tts/TTSEngine;->fastTTSBookmakr(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/model/AppBookmark;

    return-void
.end method

.method public static dialogContrastAndBrigtness(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    .line 643
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$9;

    sget v1, Lcom/foobnix/pdf/info/R$string;->contrast_and_brightness:I

    const/16 v3, 0x12c

    const/16 v4, 0x118

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$9;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    if-eqz p3, :cond_1

    .line 650
    invoke-virtual {v0, p3}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 652
    :cond_1
    const-string p0, "contrastAndBrigtness"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogCustomCrop(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    .line 492
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7;

    sget v1, Lcom/foobnix/pdf/info/R$string;->crop_white_borders:I

    const/16 v3, 0x168

    const/16 v4, 0x190

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$7;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    .line 627
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$8;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$8;-><init>()V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 632
    const-string p0, "Sample"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogEditColors(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/DrawView;ZLjava/lang/Runnable;)V
    .locals 10

    if-nez p1, :cond_0

    return-void

    .line 2500
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$22;

    invoke-direct {v0, p1, p2, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$22;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/DrawView;Ljava/lang/Runnable;)V

    invoke-virtual {p2, v0}, Lcom/foobnix/pdf/info/view/DrawView;->setOnFinishDraw(Ljava/lang/Runnable;)V

    .line 2514
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    sget v2, Lcom/foobnix/pdf/info/R$string;->annotations_draw:I

    const/16 v4, 0xfa

    const/16 v5, 0x96

    move-object v9, p0

    move-object v3, p0

    move-object v7, p1

    move-object v6, p2

    move-object v8, p4

    invoke-direct/range {v1 .. v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$23;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/view/DrawView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Landroid/widget/FrameLayout;)V

    const-string p0, "editColorsPanel"

    .line 2646
    invoke-virtual {v1, p0, p3}, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->show(Ljava/lang/String;Z)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogFooterNotes(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 7

    .line 1571
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;

    sget v1, Lcom/foobnix/pdf/info/R$string;->foot_notes:I

    const/16 v3, 0x118

    const/16 v4, 0x12c

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$17;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    const-string p0, "footNotes"

    const/4 p1, 0x1

    .line 1629
    invoke-virtual {v0, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->show(Ljava/lang/String;Z)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$16;

    invoke-direct {p1, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$16;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogGoToPage(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    .line 2255
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    sget v1, Lcom/foobnix/pdf/info/R$string;->go_to_page_dialog:I

    const/16 v3, 0x12c

    const/16 v4, 0x190

    move-object v5, p0

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;-><init>(ILandroid/widget/FrameLayout;IILandroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 2486
    const-string v1, "gotoPageDialog"

    invoke-virtual {v0, v1, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$20;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$20;-><init>()V

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogMoreBookSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 10

    .line 4602
    invoke-static {}, Lcom/foobnix/android/utils/Objects;->appHash()I

    move-result v6

    .line 4604
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    sget v1, Lcom/foobnix/pdf/info/R$string;->reading_settings:I

    const/16 v3, 0x14a

    const/16 v4, 0x230

    move-object v7, p0

    move-object v2, p0

    move-object v5, p1

    move-object v8, p2

    move-object v9, p3

    invoke-direct/range {v0 .. v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$39;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 5109
    const-string p0, "PREF_moreBookSettings"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 5110
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$40;

    invoke-direct {p0, v6, v8, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$40;-><init>(ILjava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogOnMove(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    .line 663
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$10;

    sget p2, Lcom/foobnix/pdf/info/R$string;->page_position:I

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x118

    const/16 v4, 0xfa

    move-object v2, p0

    move-object v5, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$10;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    .line 755
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$11;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$11;-><init>()V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 760
    const-string p0, "MovePage"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogPageFlipping(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 3235
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$35;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->automatic_page_flipping:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x12c

    const/16 v4, 0x17c

    move-object v2, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$35;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILjava/lang/Runnable;)V

    const-string p0, "pageFlippingDialog"

    .line 3293
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$34;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$34;-><init>()V

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogPerformanceSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 11

    .line 3814
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 3816
    invoke-static {}, Lcom/foobnix/android/utils/Objects;->appHash()I

    move-result v7

    .line 3818
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    sget v2, Lcom/foobnix/pdf/info/R$string;->advanced_settings:I

    const/16 v4, 0x14a

    const/16 v5, 0x230

    move-object v8, p0

    move-object v3, p0

    move-object v6, p1

    move-object v9, p2

    move-object v10, p3

    invoke-direct/range {v1 .. v10}, Lcom/foobnix/pdf/info/view/DragingDialogs$37;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 4585
    const-string p0, "PREF_performanceSettings"

    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 4586
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;

    invoke-direct {p0, v7, v9, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$38;-><init>(ILjava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogPreferences(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 17

    .line 5126
    invoke-static {}, Lcom/foobnix/android/utils/Objects;->appHash()I

    move-result v0

    .line 5130
    invoke-virtual/range {p1 .. p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isNotValidFile(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5131
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$41;

    sget v3, Lcom/foobnix/pdf/info/R$string;->preferences:I

    const/16 v5, 0x14a

    const/16 v6, 0x230

    move-object/from16 v7, p0

    move-object/from16 v4, p0

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$41;-><init>(ILandroid/widget/FrameLayout;IILandroid/widget/FrameLayout;)V

    return-void

    .line 5141
    :cond_0
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    sget v9, Lcom/foobnix/pdf/info/R$string;->preferences:I

    const/16 v11, 0x14a

    const/16 v12, 0x230

    move-object/from16 v14, p0

    move-object/from16 v10, p0

    move-object/from16 v13, p1

    move-object/from16 v16, p2

    move-object/from16 v15, p3

    invoke-direct/range {v8 .. v16}, Lcom/foobnix/pdf/info/view/DragingDialogs$43;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    const-string v1, "PREF_preferences"

    .line 5920
    invoke-virtual {v8, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$42;

    move-object/from16 v3, p2

    invoke-direct {v2, v0, v3, v13}, Lcom/foobnix/pdf/info/view/DragingDialogs$42;-><init>(ILjava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogRecentBooks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 2654
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$24;

    sget v1, Lcom/foobnix/pdf/info/R$string;->library:I

    const/16 v3, 0x14a

    const/16 v4, 0x230

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$24;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V

    const-string p0, "recentBooks"

    .line 2701
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$24;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogSearchText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 1384
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    sget v1, Lcom/foobnix/pdf/info/R$string;->search:I

    const/16 v3, 0xfa

    const/16 v4, 0x96

    move-object v6, p0

    move-object v2, p0

    move-object v7, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$14;-><init>(ILandroid/widget/FrameLayout;IILjava/lang/String;Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 1559
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$15;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$15;-><init>()V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 1564
    const-string p0, "searchMenu"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogSelectText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ZLjava/lang/Runnable;)V
    .locals 11

    .line 1640
    invoke-static {}, Lcom/foobnix/pdf/info/AppsConfig;->isPDF_DRAW_ENABLE()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    move v9, v1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    move v9, p2

    .line 1641
    :goto_0
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    sget v3, Lcom/foobnix/pdf/info/R$string;->text:I

    const/16 v5, 0x12c

    const/16 v6, 0x190

    move-object v8, p0

    move-object v4, p0

    move-object v7, p1

    move-object v10, p3

    invoke-direct/range {v2 .. v10}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;ZLjava/lang/Runnable;)V

    const-string p0, "text"

    .line 2242
    invoke-virtual {v2, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->show(Ljava/lang/String;Z)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$18;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$18;-><init>()V

    .line 2244
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogShowBookmarks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 13

    if-nez p1, :cond_0

    return-void

    .line 2752
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2753
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2754
    new-instance v0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x1

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;ZLcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    move-object v1, v5

    move-object v5, v6

    .line 2761
    new-instance v11, Lcom/foobnix/pdf/info/view/DragingDialogs$26;

    move-object v4, v0

    move-object v0, v11

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$26;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V

    move-object v0, v4

    .line 2767
    new-instance v9, Lcom/foobnix/pdf/info/view/DragingDialogs$27;

    invoke-direct {v9, v2, v1, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$27;-><init>(Ljava/util/List;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    .line 2788
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$28;

    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object v4, v3

    move-object v3, v0

    move-object v0, v10

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$28;-><init>(Ljava/util/List;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/util/List;Ljava/lang/Runnable;)V

    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    move-object v10, v0

    move-object v0, v3

    move-object v3, v4

    .line 2804
    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    move-object v8, v1

    sget v1, Lcom/foobnix/pdf/info/R$string;->bookmarks:I

    const/16 v3, 0x12c

    move-object v6, v4

    const/16 v4, 0x190

    move-object v7, v0

    move-object v12, v5

    move-object v0, p1

    move-object v5, v2

    move-object v2, p0

    invoke-direct/range {v0 .. v12}, Lcom/foobnix/pdf/info/view/DragingDialogs$29;-><init>(ILandroid/widget/FrameLayout;IILjava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/AdapterView$OnItemClickListener;Landroid/widget/AdapterView$OnItemLongClickListener;Landroid/view/View$OnClickListener;Ljava/lang/Runnable;)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 2928
    const-string p2, "addBookmarks"

    invoke-virtual {v0, p2, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogShowContent(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 8

    .line 2933
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$30;

    invoke-direct {v7, p1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$30;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;)V

    .line 2968
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->content_of_book:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x12c

    const/16 v4, 0x190

    move-object v6, p0

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$31;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 3110
    const-string v1, "showContent"

    invoke-virtual {v0, v1, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object p0

    .line 3111
    invoke-virtual {v7, p0}, Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;->setReference(Ljava/lang/Object;)V

    return-void
.end method

.method public static dialogSlice(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Lcom/foobnix/pdf/info/wrapper/DocumentController;",
            "Ljava/lang/Runnable;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 3123
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->split_pages_in_two:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x12c

    const/16 v4, 0xc8

    move-object v2, p0

    move-object v6, p1

    move-object v7, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$33;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILcom/foobnix/android/utils/ResultResponse;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    const-string p0, "cutDialog"

    .line 3220
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$32;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$32;-><init>()V

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogStatusBarSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 9

    .line 3305
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    sget v1, Lcom/foobnix/pdf/info/R$string;->status_bar:I

    const/16 v3, 0x14a

    const/16 v4, 0x230

    move-object v6, p0

    move-object v2, p0

    move-object v5, p1

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$36;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 3807
    const-string p0, "PREF_statusBarSettings"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogTextReplaces(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 262
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$5;

    sget v1, Lcom/foobnix/pdf/info/R$string;->word_replacement:I

    const/16 v3, 0x12c

    const/16 v4, 0x1b8

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$5;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 471
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$6;

    invoke-direct {p0, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$6;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 482
    const-string p0, "Sample"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 767
    :cond_0
    const-string v0, ""

    invoke-static {p0, p1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V

    return-void
.end method

.method public static dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 777
    :cond_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->hasNoEngines()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 778
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/Urls;->openTTS(Landroid/content/Context;)V

    return-void

    .line 782
    :cond_1
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    sget v1, Lcom/foobnix/pdf/info/R$string;->text_to_speech:I

    const/16 v3, 0x12c

    const/16 v4, 0x1e0

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$12;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 1371
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$13;

    invoke-direct {p0, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$13;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 1376
    const-string p2, "TTS"

    invoke-virtual {v0, p2, p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static dialogWebView(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    .line 214
    :cond_0
    const-string/jumbo v0, "webView DragingDialog"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 215
    new-instance v9, Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 216
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$3;

    const/16 v5, 0x12c

    const/16 v6, 0x1b8

    move-object v7, p0

    move-object v8, p1

    move-object v4, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$3;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILandroid/widget/FrameLayout;Ljava/lang/String;Landroid/webkit/WebView;)V

    .line 249
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$4;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$4;-><init>()V

    invoke-virtual {v2, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 254
    const-string v0, "WebView"

    invoke-virtual {v2, v0, p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static recentBooksOld(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 2709
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$25;

    sget v1, Lcom/foobnix/pdf/info/R$string;->recent_favorites_tags:I

    const/16 v3, 0x14a

    const/16 v4, 0x230

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$25;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V

    const-string p0, "recentBooks"

    .line 2736
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method

.method public static sample(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 195
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$1;

    sget v1, Lcom/foobnix/pdf/info/R$string;->loading_failed:I

    const/16 v3, 0x12c

    const/16 v4, 0x1b8

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$1;-><init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 202
    new-instance p0, Lcom/foobnix/pdf/info/view/DragingDialogs$2;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$2;-><init>()V

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;

    .line 207
    const-string p0, "Sample"

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-void
.end method
