.class public Lcom/foobnix/pdf/info/view/MyPopupMenu;
.super Ljava/lang/Object;
.source "MyPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;,
        Lcom/foobnix/pdf/info/view/MyPopupMenu$MyMenuItem;
    }
.end annotation


# instance fields
.field private anchor:Landroid/view/View;

.field c:Landroid/content/Context;

.field private isTabsActivity:Z

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;",
            ">;"
        }
    .end annotation
.end field

.field private onDismissListener:Landroid/widget/PopupWindow$OnDismissListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetisTabsActivity(Lcom/foobnix/pdf/info/view/MyPopupMenu;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->isTabsActivity:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetonDismissListener(Lcom/foobnix/pdf/info/view/MyPopupMenu;)Landroid/widget/PopupWindow$OnDismissListener;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->onDismissListener:Landroid/widget/PopupWindow$OnDismissListener;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->list:Ljava/util/List;

    .line 59
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->anchor:Landroid/view/View;

    .line 61
    instance-of p1, p1, Lcom/foobnix/ui2/MainTabs2;

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->isTabsActivity:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->list:Ljava/util/List;

    .line 67
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    .line 68
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->anchor:Landroid/view/View;

    .line 69
    instance-of p1, v0, Lcom/foobnix/ui2/MainTabs2;

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->isTabsActivity:Z

    return-void
.end method

.method private measureContentWidth(Landroid/widget/ListAdapter;Landroid/content/Context;)I
    .locals 10

    const/4 v0, 0x0

    .line 268
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 269
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 270
    invoke-interface {p1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v3

    const/4 v4, 0x0

    move v5, v0

    move v6, v5

    move-object v7, v4

    move-object v8, v7

    :goto_0
    if-ge v0, v3, :cond_3

    .line 272
    invoke-interface {p1, v0}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v9

    if-eq v9, v6, :cond_0

    move-object v8, v4

    move v6, v9

    :cond_0
    if-nez v7, :cond_1

    .line 279
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 282
    :cond_1
    invoke-interface {p1, v0, v8, v7}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    .line 283
    invoke-virtual {v8, v1, v2}, Landroid/view/View;->measure(II)V

    .line 285
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    if-le v9, v5, :cond_2

    move v5, v9

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v5
.end method


# virtual methods
.method public getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 2

    .line 296
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    .line 297
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getMenu(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 2

    .line 301
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    .line 302
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->list:Ljava/util/List;

    invoke-interface {v1, p1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-object v0
.end method

.method public getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 1

    .line 307
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    .line 308
    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 309
    invoke-virtual {v0, p2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 310
    new-instance p1, Lcom/foobnix/pdf/info/view/MyPopupMenu$4;

    invoke-direct {p1, p0, p3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$4;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 318
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->list:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public setAnchor(Landroid/view/View;)V
    .locals 0

    .line 324
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->anchor:Landroid/view/View;

    return-void
.end method

.method public setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->onDismissListener:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method

.method public show()V
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 75
    invoke-virtual {p0, v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show(IZ)V

    return-void
.end method

.method public show(IZ)V
    .locals 9

    const/4 v1, 0x0

    .line 80
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    instance-of v2, v0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v2, :cond_0

    .line 81
    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ADS;->hideAdsTemp(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 84
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 87
    :cond_0
    :goto_0
    new-instance v8, Landroid/widget/ListPopupWindow;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableAccessibility:Z

    if-eqz v0, :cond_1

    .line 91
    invoke-virtual {p0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/info/R$string;->close:I

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/info/view/MyPopupMenu$1;

    invoke-direct {v2, p0, v8}, Lcom/foobnix/pdf/info/view/MyPopupMenu$1;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 101
    :cond_1
    new-instance v3, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    sget v6, Lcom/foobnix/pdf/info/R$layout;->item_dict_line:I

    iget-object v7, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->list:Ljava/util/List;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;ILjava/util/List;Landroid/widget/ListPopupWindow;)V

    .line 198
    iget-object v0, v4, Lcom/foobnix/pdf/info/view/MyPopupMenu;->anchor:Landroid/view/View;

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    .line 200
    invoke-virtual {v8, v0}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    .line 201
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;

    invoke-direct {v0, p0, v8}, Lcom/foobnix/pdf/info/view/MyPopupMenu$3;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v8, v0}, Landroid/widget/ListPopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 224
    iget-object v0, v4, Lcom/foobnix/pdf/info/view/MyPopupMenu;->anchor:Landroid/view/View;

    invoke-virtual {v8, v0}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    .line 227
    invoke-virtual {v8, v3}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 230
    :try_start_1
    iget-object v0, v4, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    invoke-direct {p0, v3, v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->measureContentWidth(Landroid/widget/ListAdapter;Landroid/content/Context;)I

    move-result v0

    const/16 v2, 0x14

    invoke-static {v2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {v8, v0}, Landroid/widget/ListPopupWindow;->setWidth(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 232
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/16 v0, 0xc8

    .line 233
    invoke-virtual {v8, v0}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    :goto_1
    if-eqz p2, :cond_2

    .line 236
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    const/16 v0, 0x50

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {v8, p2}, Landroid/widget/ListPopupWindow;->setHeight(I)V

    .line 242
    :cond_2
    :try_start_2
    invoke-virtual {v8}, Landroid/widget/ListPopupWindow;->show()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    move-object p2, v0

    .line 244
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_2
    const/4 p2, -0x1

    if-eq p1, p2, :cond_4

    add-int/lit8 p1, p1, -0x2

    .line 248
    invoke-virtual {v8, p1}, Landroid/widget/ListPopupWindow;->setSelection(I)V

    goto :goto_3

    .line 251
    :cond_3
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, v4, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 252
    new-instance p2, Landroid/widget/ListView;

    iget-object v0, v4, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 253
    invoke-virtual {p2, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 254
    invoke-virtual {p2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 255
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 256
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_4
    :goto_3
    return-void
.end method
