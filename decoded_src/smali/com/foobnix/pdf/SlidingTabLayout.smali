.class public Lcom/foobnix/pdf/SlidingTabLayout;
.super Landroid/widget/HorizontalScrollView;
.source "SlidingTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;,
        Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;,
        Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;
    }
.end annotation


# static fields
.field private static POS_HORIZONTAL:I = 0x0

.field private static POS_VERTICAL:I = 0x1

.field private static TAB_VIEW_PADDING_DIPS:I = 0x0

.field private static final TAB_VIEW_TEXT_SIZE_SP:I = 0xc

.field private static final TITLE_OFFSET_DIPS:I = 0x18

.field private static myPOS:I = 0x1


# instance fields
.field private final mTabStrip:Lcom/foobnix/pdf/SlidingTabStrip;

.field private mTabViewLayoutId:I

.field private mTabViewTextViewId:I

.field private mTitleOffset:I

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field onDoubleClickAction:Lcom/foobnix/android/utils/IntegerResponse;

.field swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;


# direct methods
.method static bridge synthetic -$$Nest$fgetmViewPager(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmViewPagerPageChangeListener(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mscrollToTab(Lcom/foobnix/pdf/SlidingTabLayout;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/SlidingTabLayout;->scrollToTab(II)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    .line 61
    sput v0, Lcom/foobnix/pdf/SlidingTabLayout;->TAB_VIEW_PADDING_DIPS:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, v0}, Lcom/foobnix/pdf/SlidingTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 78
    invoke-direct {p0, p1, p2, v0}, Lcom/foobnix/pdf/SlidingTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 82
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 85
    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/SlidingTabLayout;->setHorizontalScrollBarEnabled(Z)V

    const/4 p3, 0x1

    .line 87
    invoke-virtual {p0, p3}, Lcom/foobnix/pdf/SlidingTabLayout;->setFillViewport(Z)V

    .line 89
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr p3, v0

    float-to-int p3, p3

    iput p3, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTitleOffset:I

    .line 91
    new-instance p3, Lcom/foobnix/pdf/SlidingTabStrip;

    invoke-direct {p3, p1}, Lcom/foobnix/pdf/SlidingTabStrip;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabStrip:Lcom/foobnix/pdf/SlidingTabStrip;

    .line 92
    filled-new-array {p2}, [I

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/foobnix/pdf/SlidingTabStrip;->setDividerColors([I)V

    return-void
.end method

.method private populateTabStrip()V
    .locals 11

    .line 239
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/adapter/TabsAdapter2;

    if-nez v0, :cond_0

    return-void

    .line 244
    :cond_0
    new-instance v1, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;-><init>(Lcom/foobnix/pdf/SlidingTabLayout;Lcom/foobnix/pdf/SlidingTabLayout-IA;)V

    const/4 v3, 0x0

    move v4, v3

    .line 246
    :goto_0
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/TabsAdapter2;->getCount()I

    move-result v5

    if-ge v4, v5, :cond_9

    .line 251
    iget v5, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabViewLayoutId:I

    if-eqz v5, :cond_1

    .line 254
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    iget v6, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabViewLayoutId:I

    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v7

    invoke-virtual {v5, v6, v7, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v5

    .line 255
    iget v6, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabViewTextViewId:I

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    goto :goto_1

    :cond_1
    move-object v5, v2

    move-object v6, v5

    :goto_1
    const/4 v7, 0x3

    if-nez v5, :cond_2

    .line 259
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/foobnix/pdf/SlidingTabLayout;->createDefaultTabView(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v5

    .line 260
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v8, v7, :cond_2

    .line 261
    move-object v8, v5

    check-cast v8, Landroid/widget/TextView;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_2
    if-nez v6, :cond_3

    .line 265
    const-class v8, Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 266
    move-object v6, v5

    check-cast v6, Landroid/widget/TextView;

    :cond_3
    if-eqz v6, :cond_8

    .line 270
    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/adapter/TabsAdapter2;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v8

    .line 271
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/model/AppState;->tabWithNames:Z

    if-eqz v9, :cond_4

    .line 272
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 274
    :cond_4
    const-string v9, ""

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    :goto_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v10, Lcom/foobnix/pdf/info/R$string;->tab:I

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 280
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/adapter/TabsAdapter2;->getIconResId(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v9, 0x1c

    .line 282
    :try_start_1
    invoke-static {v9}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v9

    .line 283
    invoke-virtual {v8, v3, v3, v9, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 285
    sget v9, Lcom/foobnix/pdf/SlidingTabLayout;->myPOS:I

    sget v10, Lcom/foobnix/pdf/SlidingTabLayout;->POS_VERTICAL:I

    if-ne v9, v10, :cond_5

    .line 286
    invoke-virtual {v6, v2, v8, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 288
    :cond_5
    invoke-virtual {v6, v8, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception v9

    goto :goto_3

    :catch_1
    move-exception v9

    move-object v8, v2

    .line 291
    :goto_3
    new-array v10, v3, [Ljava/lang/Object;

    invoke-static {v9, v10}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_4
    const/4 v9, 0x5

    .line 295
    invoke-static {v9}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 297
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v9, v7, :cond_6

    .line 299
    sget v7, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_5

    :cond_6
    const/4 v7, -0x1

    if-eqz v8, :cond_7

    .line 302
    invoke-static {v8, v7}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 304
    :cond_7
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 308
    :goto_5
    new-instance v6, Lcom/foobnix/pdf/SlidingTabLayout$1;

    invoke-direct {v6, p0, v1, v4}, Lcom/foobnix/pdf/SlidingTabLayout$1;-><init>(Lcom/foobnix/pdf/SlidingTabLayout;Landroid/view/View$OnClickListener;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v7, v9, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v7}, Lcom/foobnix/pdf/SlidingTabStrip;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 327
    :cond_9
    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/SlidingTabLayout;->updateIcons(I)V

    return-void
.end method

.method private scrollToTab(II)V
    .locals 1

    .line 341
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    if-ltz p1, :cond_3

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 346
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 349
    invoke-virtual {v0}, Landroid/widget/TextView;->getLeft()I

    move-result v0

    add-int/2addr v0, p2

    if-gtz p1, :cond_1

    if-lez p2, :cond_2

    .line 354
    :cond_1
    iget p1, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTitleOffset:I

    sub-int/2addr v0, p1

    :cond_2
    const/4 p1, 0x0

    .line 358
    invoke-virtual {p0, v0, p1}, Lcom/foobnix/pdf/SlidingTabLayout;->scrollTo(II)V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public addSwipeRefreshLayout(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-void
.end method

.method protected createDefaultTabView(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 5

    .line 208
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x11

    .line 209
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    .line 210
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 213
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 214
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 215
    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 217
    sget p1, Lcom/foobnix/pdf/SlidingTabLayout;->myPOS:I

    sget v1, Lcom/foobnix/pdf/SlidingTabLayout;->POS_HORIZONTAL:I

    if-ne p1, v1, :cond_0

    .line 218
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    goto :goto_0

    .line 220
    :cond_0
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 221
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 224
    :goto_0
    sget p1, Lcom/foobnix/pdf/SlidingTabLayout;->TAB_VIEW_PADDING_DIPS:I

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v1

    float-to-int p1, p1

    .line 225
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->tabWithNames:Z

    if-eqz v1, :cond_1

    .line 226
    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0

    .line 228
    :cond_1
    sget v1, Lcom/foobnix/pdf/SlidingTabLayout;->myPOS:I

    sget v2, Lcom/foobnix/pdf/SlidingTabLayout;->POS_HORIZONTAL:I

    if-ne v1, v2, :cond_2

    int-to-double v1, p1

    const-wide v3, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v1, v3

    double-to-int v1, v1

    .line 229
    invoke-virtual {v0, v1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0

    :cond_2
    int-to-double v1, p1

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v1, v3

    double-to-int v1, v1

    const/4 v2, 0x0

    .line 231
    invoke-virtual {v0, p1, v1, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method public getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabStrip:Lcom/foobnix/pdf/SlidingTabStrip;

    return-object v0
.end method

.method public init()V
    .locals 3

    .line 105
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->tapPositionTop:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/foobnix/pdf/SlidingTabLayout;->POS_HORIZONTAL:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/foobnix/pdf/SlidingTabLayout;->POS_VERTICAL:I

    :goto_0
    sput v0, Lcom/foobnix/pdf/SlidingTabLayout;->myPOS:I

    .line 106
    sget v1, Lcom/foobnix/pdf/SlidingTabLayout;->POS_HORIZONTAL:I

    if-ne v0, v1, :cond_1

    const/16 v0, 0xa

    goto :goto_1

    :cond_1
    const/4 v0, 0x7

    :goto_1
    sput v0, Lcom/foobnix/pdf/SlidingTabLayout;->TAB_VIEW_PADDING_DIPS:I

    .line 107
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {p0, v0, v1, v2}, Lcom/foobnix/pdf/SlidingTabLayout;->addView(Landroid/view/View;II)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 333
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onAttachedToWindow()V

    .line 335
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_0

    .line 336
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/foobnix/pdf/SlidingTabLayout;->scrollToTab(II)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 113
    const-string v0, "onTouchEvent-ev"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 114
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz v0, :cond_2

    .line 115
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/foobnix/pdf/SlidingTabLayout;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-static {v0, v2}, Lcom/foobnix/ui2/MainTabs2;->isPullToRefreshEnable(Landroid/content/Context;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 126
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    goto :goto_0

    .line 120
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setEnabled(Z)V

    .line 133
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setCustomTabColorizer(Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;)V
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip;->setCustomTabColorizer(Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;)V

    return-void
.end method

.method public setCustomTabView(II)V
    .locals 0

    .line 184
    iput p1, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabViewLayoutId:I

    .line 185
    iput p2, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mTabViewTextViewId:I

    return-void
.end method

.method public varargs setDividerColors([I)V
    .locals 1

    .line 162
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip;->setDividerColors([I)V

    return-void
.end method

.method public setOnDoubleClickAction(Lcom/foobnix/android/utils/IntegerResponse;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout;->onDoubleClickAction:Lcom/foobnix/android/utils/IntegerResponse;

    return-void
.end method

.method public setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-void
.end method

.method public varargs setSelectedIndicatorColors([I)V
    .locals 1

    .line 153
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip;->setSelectedIndicatorColors([I)V

    return-void
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 2

    .line 194
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->removeAllViews()V

    .line 196
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_0

    .line 198
    new-instance v0, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/foobnix/pdf/SlidingTabLayout$InternalViewPagerListener;-><init>(Lcom/foobnix/pdf/SlidingTabLayout;Lcom/foobnix/pdf/SlidingTabLayout-IA;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 199
    invoke-direct {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->populateTabStrip()V

    :cond_0
    return-void
.end method

.method public updateIcons(I)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    .line 368
    :goto_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 369
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-ne v1, p1, :cond_0

    const/4 v3, -0x1

    goto :goto_1

    .line 370
    :cond_0
    sget v3, Lcom/foobnix/pdf/info/TintUtil;->colorSecondTab:I

    .line 374
    :goto_1
    sget v4, Lcom/foobnix/pdf/SlidingTabLayout;->myPOS:I

    sget v5, Lcom/foobnix/pdf/SlidingTabLayout;->POS_VERTICAL:I

    if-ne v4, v5, :cond_1

    .line 375
    invoke-virtual {v2}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v4, v4, v5

    goto :goto_2

    .line 377
    :cond_1
    invoke-virtual {v2}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v4

    aget-object v4, v4, v0

    .line 380
    :goto_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    .line 381
    sget v3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v4, v3}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 382
    sget v3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 384
    :cond_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 385
    invoke-static {v4, v3}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method
