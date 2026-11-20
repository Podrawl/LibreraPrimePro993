.class Lcom/foobnix/pdf/info/view/DragingDialogs$19;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSelectText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$reloadUI:Ljava/lang/Runnable;

.field final synthetic val$withAnnotation:Z


# direct methods
.method public static synthetic $r8$lambda$1UyCJ04khTNLN7O0cWUwv5wGEy0(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->lambda$getContentView$3(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Gl9LFZPDMgRflNcvDUtNfi72J64(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->lambda$getContentView$2(Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Zpkkx0J8NAOoScZ0LilghdJs6W8(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->lambda$getContentView$1(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gDDkuq24k-ELm0KkPOaH0eM1puU(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->lambda$getContentView$0(Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;ZLjava/lang/Runnable;)V
    .locals 0

    .line 1641
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    iput-boolean p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$withAnnotation:Z

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$reloadUI:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method private synthetic lambda$getContentView$0(Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/MenuItem;)Z
    .locals 0

    .line 1803
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1805
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    .line 1808
    invoke-static {p3, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogWebView(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$getContentView$1(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 3

    .line 1796
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1797
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {v0, p4, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1798
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    .line 1799
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1800
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 1798
    invoke-virtual {p2, p3}, Lcom/foobnix/model/AppData;->getWebDictionaries(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    .line 1801
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    .line 1802
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    invoke-interface {v1, p4}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2, p4, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;)V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    goto :goto_0

    .line 1814
    :cond_0
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private synthetic lambda$getContentView$2(Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/MenuItem;)Z
    .locals 0

    .line 1825
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1827
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    .line 1830
    invoke-static {p3, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogWebView(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$getContentView$3(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 3

    .line 1818
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1819
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {v0, p4, p2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1820
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    .line 1821
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1822
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 1820
    invoke-virtual {p2, p3}, Lcom/foobnix/model/AppData;->getWebSearch(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    .line 1823
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    .line 1824
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    invoke-interface {v1, p4}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p2, p4, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/util/Map;Ljava/lang/String;Landroid/widget/FrameLayout;)V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    goto :goto_0

    .line 1834
    :cond_0
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 29

    move-object/from16 v1, p0

    .line 1643
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_selected_text:I

    const/4 v2, 0x0

    const/4 v13, 0x0

    move-object/from16 v3, p1

    invoke-virtual {v3, v0, v2, v13}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v14

    .line 1644
    sget v0, Lcom/foobnix/pdf/info/R$id;->colorsLine:I

    invoke-virtual {v14, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/widget/LinearLayout;

    .line 1645
    invoke-virtual {v15}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1646
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/foobnix/model/AppState;->COLORS:Ljava/util/List;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1647
    invoke-interface {v0, v13}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1648
    invoke-interface {v0, v13}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1650
    sget v2, Lcom/foobnix/pdf/info/R$id;->onUnderline:I

    invoke-virtual {v14, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/widget/ImageView;

    .line 1651
    sget v2, Lcom/foobnix/pdf/info/R$id;->onStrike:I

    invoke-virtual {v14, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/widget/ImageView;

    .line 1652
    sget v2, Lcom/foobnix/pdf/info/R$id;->onSelection:I

    invoke-virtual {v14, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageView;

    .line 1653
    sget v2, Lcom/foobnix/pdf/info/R$id;->onAddCustom:I

    invoke-virtual {v14, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageView;

    .line 1655
    sget v2, Lcom/foobnix/pdf/info/R$id;->customsLayout:I

    invoke-virtual {v14, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/LinearLayout;

    .line 1657
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    invoke-direct {v2, v1, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/LinearLayout;)V

    .line 1709
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 1711
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;

    invoke-direct {v8, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1760
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1761
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1762
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1764
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 1766
    invoke-virtual {v15}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v9, Lcom/foobnix/pdf/info/R$layout;->item_color:I

    invoke-virtual {v0, v9, v15, v13}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    .line 1769
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->bg_border_2_lines:I

    invoke-virtual {v9, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1770
    sget v0, Lcom/foobnix/pdf/info/R$id;->itColor:I

    invoke-virtual {v9, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1771
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    .line 1772
    invoke-virtual {v0, v10}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1773
    invoke-virtual {v9, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1775
    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1777
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/lang/String;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 1789
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->editText:I

    invoke-virtual {v14, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/EditText;

    .line 1790
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 1793
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1795
    sget v3, Lcom/foobnix/pdf/info/R$id;->onTranslate:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, v4, v14, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1817
    sget v3, Lcom/foobnix/pdf/info/R$id;->onGoogle:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, v4, v14, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/EditText;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1837
    sget v3, Lcom/foobnix/pdf/info/R$id;->onAddToBookmark:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1850
    sget v3, Lcom/foobnix/pdf/info/R$id;->readTTS:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1862
    sget v3, Lcom/foobnix/pdf/info/R$id;->readTTS:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$19$6;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1872
    sget v3, Lcom/foobnix/pdf/info/R$id;->readTTSNext:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1903
    sget v3, Lcom/foobnix/pdf/info/R$id;->onShare:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 1904
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1942
    sget v3, Lcom/foobnix/pdf/info/R$id;->onCopy:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$19$9;

    invoke-direct {v4, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V

    .line 1944
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1957
    sget v3, Lcom/foobnix/pdf/info/R$id;->onBookSearch:I

    invoke-virtual {v14, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2

    if-eqz v0, :cond_1

    .line 1963
    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x8

    goto :goto_1

    :cond_1
    move v5, v13

    .line 1962
    :goto_1
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1964
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;

    invoke-direct {v5, v1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1972
    :cond_2
    sget v0, Lcom/foobnix/pdf/info/R$id;->dictionaryLine:I

    invoke-virtual {v14, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 1973
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    move-object v5, v7

    .line 1975
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    .line 1977
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v7, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1979
    const-string v0, "text/plain"

    invoke-virtual {v7, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1981
    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9}, Landroid/content/Intent;-><init>()V

    .line 1982
    const-string v8, "android.intent.action.SEARCH"

    invoke-virtual {v9, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1984
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    .line 1985
    const-string v8, "android.intent.action.SEND"

    invoke-virtual {v11, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1986
    invoke-virtual {v11, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-object v8, v5

    .line 1988
    new-instance v5, Landroid/content/Intent;

    const-string v0, "colordict.intent.action.SEARCH"

    invoke-direct {v5, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1990
    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    move-object v10, v6

    .line 1992
    invoke-static {v7, v0}, Lcom/foobnix/pdf/info/DictsHelper;->resolveInfosList(Landroid/content/Intent;Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object v6

    move-object v12, v8

    .line 1993
    invoke-static {v9, v0}, Lcom/foobnix/pdf/info/DictsHelper;->resolveInfosList(Landroid/content/Intent;Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object v8

    move-object/from16 v16, v10

    .line 1994
    invoke-static {v11, v0}, Lcom/foobnix/pdf/info/DictsHelper;->resolveInfosList(Landroid/content/Intent;Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object v10

    const/16 p1, 0x8

    .line 1995
    invoke-static {v5, v0}, Lcom/foobnix/pdf/info/DictsHelper;->resolveInfosList(Landroid/content/Intent;Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object v4

    .line 1997
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1998
    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2001
    invoke-interface {v0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2003
    invoke-interface {v0, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2004
    invoke-interface {v0, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2006
    iget-object v13, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v13}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v13

    move-object/from16 v17, v0

    const-string v0, "lastDict"

    move-object/from16 v18, v2

    const/4 v2, 0x0

    invoke-virtual {v13, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v13

    .line 2007
    const-string v0, "last"

    const-string v2, ""

    move-object/from16 v19, v15

    invoke-interface {v13, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v20, v13

    .line 2009
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 2010
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/16 v21, 0x2c

    if-eqz v0, :cond_9

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v22, v2

    move-object v2, v0

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 2011
    sget-object v0, Lcom/foobnix/model/AppState;->appDictionariesKeys:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_3
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object/from16 v24, v3

    .line 2012
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    move-object/from16 v25, v4

    .line 2014
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 2015
    invoke-static {v0}, Lcom/foobnix/pdf/info/DictsHelper;->getHash(Landroid/content/pm/ActivityInfo;)I

    move-result v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->rememberDictHash2:I

    if-ne v0, v3, :cond_3

    goto :goto_4

    :cond_3
    move-object/from16 v28, v12

    move-object/from16 v27, v13

    move-object/from16 p1, v14

    move-object/from16 v12, v20

    move-object/from16 v13, v22

    move-object/from16 v4, v25

    const/4 v3, 0x0

    move-object/from16 v20, v2

    move-object/from16 v2, v24

    goto/16 :goto_c

    .line 2017
    :cond_4
    :goto_4
    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object/from16 v3, v24

    move-object/from16 v4, v25

    goto :goto_3

    .line 2020
    :cond_5
    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2022
    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "Add APP"

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2024
    :try_start_0
    new-instance v0, Landroid/widget/ImageView;

    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2025
    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v4, Lcom/foobnix/pdf/info/R$string;->no_tint:I

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 2026
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static/range {v21 .. v21}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_6

    move-object/from16 v26, v5

    .line 2027
    :try_start_1
    invoke-static/range {v21 .. v21}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2028
    invoke-static/range {p1 .. p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2029
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2030
    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 2031
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v4, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 2032
    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 2033
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object v3, v0

    .line 2034
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_5

    move-object/from16 v28, v12

    move-object/from16 v27, v13

    move-object/from16 p1, v14

    move-object/from16 v12, v20

    move-object/from16 v13, v22

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    move-object v14, v3

    move-object v3, v2

    move-object/from16 v2, v18

    :try_start_2
    invoke-direct/range {v0 .. v12}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;Landroid/content/pm/ResolveInfo;Ljava/util/List;Landroid/content/Intent;Ljava/util/List;Landroid/content/Intent;Ljava/util/List;Landroid/content/Intent;Ljava/util/List;Landroid/content/Intent;Landroid/content/SharedPreferences;)V

    invoke-virtual {v14, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2141
    iget-object v0, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_4

    if-nez v0, :cond_7

    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_2

    move-object/from16 v18, v2

    :try_start_4
    iget-object v2, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 2142
    invoke-static {v2}, Lcom/foobnix/pdf/info/DictsHelper;->getHash(Landroid/content/pm/ActivityInfo;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2141
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_4} :catch_1

    if-eqz v0, :cond_6

    move-object/from16 v20, v3

    move-object/from16 v2, v24

    goto :goto_7

    :cond_6
    move-object/from16 v2, v24

    .line 2145
    :try_start_5
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_5} :catch_0

    move-object/from16 v20, v3

    goto :goto_8

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v0

    move-object/from16 v18, v2

    :goto_5
    move-object/from16 v2, v24

    :goto_6
    move-object/from16 v20, v3

    goto :goto_b

    :cond_7
    move-object/from16 v18, v2

    move-object/from16 v2, v24

    move-object/from16 v20, v3

    :goto_7
    const/4 v3, 0x0

    .line 2143
    :try_start_6
    invoke-virtual {v2, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6 .. :try_end_6} :catch_3

    :goto_8
    const/4 v3, 0x0

    goto :goto_c

    :catch_3
    move-exception v0

    goto :goto_b

    :catch_4
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v20, v3

    goto :goto_a

    :catch_5
    move-exception v0

    move-object/from16 v28, v12

    move-object/from16 v27, v13

    move-object/from16 p1, v14

    move-object/from16 v12, v20

    move-object/from16 v13, v22

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    goto :goto_9

    :catch_6
    move-exception v0

    move-object/from16 v28, v12

    move-object/from16 v27, v13

    move-object/from16 p1, v14

    move-object/from16 v12, v20

    move-object/from16 v13, v22

    move-object/from16 v4, v25

    :goto_9
    move-object/from16 v20, v2

    :goto_a
    move-object/from16 v2, v24

    :goto_b
    const/4 v3, 0x0

    .line 2148
    new-array v14, v3, [Ljava/lang/Object;

    invoke-static {v0, v14}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_c
    move-object/from16 v14, p1

    move-object v3, v2

    move-object/from16 v22, v13

    move-object/from16 v2, v20

    move-object/from16 v13, v27

    const/16 p1, 0x8

    move-object/from16 v20, v12

    move-object/from16 v12, v28

    goto/16 :goto_3

    :cond_8
    move-object v2, v3

    move-object/from16 v28, v12

    move-object/from16 v2, v22

    goto/16 :goto_2

    :cond_9
    move-object v2, v3

    move-object/from16 v28, v12

    move-object/from16 p1, v14

    move-object/from16 v12, v20

    .line 2154
    new-instance v0, Landroid/widget/ImageView;

    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2155
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static/range {v21 .. v21}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    .line 2156
    invoke-static/range {v21 .. v21}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2157
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2158
    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_371_plus:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2159
    sget v3, Lcom/foobnix/pdf/info/R$drawable;->bg_border_ltgray:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    const v3, -0x333334

    .line 2161
    invoke-static {v0, v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 2163
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;

    invoke-direct {v3, v1, v12}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2186
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2187
    sget v4, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v6, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 2188
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2190
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2192
    sget v0, Lcom/foobnix/pdf/info/R$id;->onUnderline:I

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19$13;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$13;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;)V

    .line 2194
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2203
    sget v0, Lcom/foobnix/pdf/info/R$id;->onStrike:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;)V

    .line 2205
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2214
    sget v0, Lcom/foobnix/pdf/info/R$id;->onSelection:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19$15;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$15;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;)V

    .line 2216
    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2226
    sget-object v0, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v3

    .line 2228
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 2226
    invoke-virtual {v0, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-boolean v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$withAnnotation:Z

    if-eqz v0, :cond_a

    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 2228
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    instance-of v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    if-nez v0, :cond_a

    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 2229
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isPasswordProtected()Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    move-object/from16 v3, v19

    const/16 v4, 0x8

    .line 2230
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2231
    sget v0, Lcom/foobnix/pdf/info/R$id;->onUnderline:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 2232
    sget v0, Lcom/foobnix/pdf/info/R$id;->onStrike:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 2233
    sget v0, Lcom/foobnix/pdf/info/R$id;->onSelection:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    move-object/from16 v10, v16

    .line 2234
    invoke-virtual {v10, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    move-object/from16 v5, v28

    .line 2235
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_b
    return-object v2
.end method
