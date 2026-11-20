.class public Lcom/foobnix/pdf/info/view/BookmarkPanel;
.super Ljava/lang/Object;
.source "BookmarkPanel.java"


# static fields
.field private static final SIZE:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_40:I

    sput v0, Lcom/foobnix/pdf/info/view/BookmarkPanel;->SIZE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static showPagesHelper(Landroid/widget/LinearLayout;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 13

    move-object/from16 v6, p3

    .line 34
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 38
    :cond_0
    sget v8, Lcom/foobnix/pdf/info/TintUtil;->color:I

    const/4 v0, -0x1

    const/16 v1, 0x32

    .line 39
    invoke-static {v0, v1}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v9

    .line 41
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInMusicMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 42
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 43
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInBookMode:Z

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isBookMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 44
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 45
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInScrollMode:Z

    if-eqz v0, :cond_7

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isScrollMode()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 46
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 53
    :goto_0
    invoke-static {v6, v8}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 54
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->bg_border_ltgray_dash:I

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 55
    invoke-static {v6, v8}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColorWithDash(Landroid/view/View;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 60
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 62
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 63
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/foobnix/model/AppBookmark;

    .line 65
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result v0

    .line 66
    new-instance v11, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 67
    iget-object v1, v2, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    move-object/from16 v7, p4

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 68
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowBookmarsPanelText:Z

    if-eqz v1, :cond_3

    if-nez v12, :cond_3

    .line 69
    iget-object v1, v2, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    const/16 v3, 0x14

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/TxtUtils;->substringSmart(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->firstUppercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 73
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    :goto_2
    iget-boolean v1, v2, Lcom/foobnix/model/AppBookmark;->isF:Z

    if-eqz v1, :cond_4

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " :{"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    :cond_4
    invoke-virtual {v11}, Landroid/widget/TextView;->setSingleLine()V

    const/16 v1, 0x11

    .line 81
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 82
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v3, 0x1

    invoke-virtual {v11, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 83
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 84
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->bg_border_ltgray_dash:I

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 85
    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    invoke-static {v11, v8}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColorWithDash(Landroid/view/View;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 92
    new-instance v1, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;

    invoke-direct {v1, v2, p2, v0}, Lcom/foobnix/pdf/info/view/BookmarkPanel$1;-><init>(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    new-instance v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    move-object v4, p0

    move-object v5, p1

    move-object v1, p2

    move-object/from16 v3, p5

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/model/AppBookmark;Ljava/lang/Runnable;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/ImageView;Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 130
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowBookmarsPanelText:Z

    if-eqz v0, :cond_5

    if-nez v12, :cond_5

    .line 131
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_8:I

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_8:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v11, v0, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 132
    sget v0, Lcom/foobnix/pdf/info/view/BookmarkPanel;->SIZE:I

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 133
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 134
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_3:I

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 135
    invoke-virtual {p0, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 137
    :cond_5
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    sget v1, Lcom/foobnix/pdf/info/view/BookmarkPanel;->SIZE:I

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 138
    sget v1, Lcom/foobnix/android/utils/Dips;->DP_3:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 139
    invoke-virtual {p0, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    move-object/from16 v6, p3

    goto/16 :goto_1

    :cond_6
    :goto_4
    return-void

    :cond_7
    const/16 p0, 0x8

    .line 48
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
