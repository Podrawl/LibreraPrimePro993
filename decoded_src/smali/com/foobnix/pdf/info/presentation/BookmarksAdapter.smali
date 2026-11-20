.class public Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;
.super Landroid/widget/BaseAdapter;
.source "BookmarksAdapter.java"


# instance fields
.field private final allData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field private higlightText:Ljava/lang/String;

.field private muxnumberOfLines:I

.field private final objects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field private onRefresh:Ljava/lang/Runnable;

.field private final submenu:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetallData(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->allData:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcontroller(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Lcom/foobnix/pdf/info/wrapper/DocumentController;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetobjects(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->objects:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonRefresh(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->onRefresh:Ljava/lang/Runnable;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;ZLcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;Z",
            "Lcom/foobnix/pdf/info/wrapper/DocumentController;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x3

    .line 31
    iput v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->muxnumberOfLines:I

    .line 42
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->context:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->objects:Ljava/util/List;

    .line 44
    iput-object p3, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->allData:Ljava/util/List;

    .line 45
    iput-boolean p4, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->submenu:Z

    .line 46
    iput-object p5, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 47
    iput-object p6, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->onRefresh:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->objects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getHiglightText()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->higlightText:Ljava/lang/String;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getMuxnumberOfLines()I
    .locals 1

    .line 136
    iget v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->muxnumberOfLines:I

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 52
    iget-object p2, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/foobnix/pdf/info/R$layout;->bookmark_item:I

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 55
    :cond_0
    iget-object p3, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->objects:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/model/AppBookmark;

    .line 57
    sget p3, Lcom/foobnix/pdf/info/R$id;->text:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 58
    iget v1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->muxnumberOfLines:I

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 59
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 60
    sget v1, Lcom/foobnix/pdf/info/R$id;->page:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 61
    sget v2, Lcom/foobnix/pdf/info/R$id;->title:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 62
    sget v3, Lcom/foobnix/pdf/info/R$id;->image:I

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 63
    sget v4, Lcom/foobnix/pdf/info/R$id;->cloudImage:I

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    const/16 v5, 0x8

    .line 64
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 65
    sget v4, Lcom/foobnix/pdf/info/R$id;->remove2:I

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 66
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 67
    sget v6, Lcom/foobnix/pdf/info/R$id;->remove:I

    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    .line 69
    invoke-virtual {v3}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    .line 70
    invoke-virtual {v3}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    const/4 v6, 0x0

    invoke-static {v3, v6}, Landroidx/core/view/ViewCompat;->setElevation(Landroid/view/View;F)V

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 73
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v3, :cond_1

    .line 74
    iget-object v3, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 75
    :cond_1
    iget-object v3, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result v3

    .line 73
    :goto_0
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(I)Ljava/lang/String;

    move-result-object v3

    .line 76
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 78
    iget-boolean v2, p1, Lcom/foobnix/model/AppBookmark;->isF:Z

    if-eqz v2, :cond_2

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "{"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v5, "}: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p1, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 81
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/foobnix/model/AppBookmark;->getPage(I)I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p1, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3

    .line 87
    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    .line 88
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    const/high16 v2, -0x1000000

    .line 89
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    :cond_3
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v3, 0xc

    .line 94
    invoke-virtual {v2, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v3, 0xd

    .line 95
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 96
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 97
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    invoke-virtual {p3}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    new-instance p3, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;

    invoke-direct {p3, p0, p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;-><init>(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Lcom/foobnix/model/AppBookmark;)V

    invoke-virtual {v4, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public setHiglightText(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->higlightText:Ljava/lang/String;

    return-void
.end method

.method public setMuxnumberOfLines(I)V
    .locals 0

    .line 140
    iput p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->muxnumberOfLines:I

    return-void
.end method
