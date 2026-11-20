.class public Lcom/foobnix/pdf/info/presentation/BrowserAdapter;
.super Landroid/widget/BaseAdapter;
.source "BrowserAdapter.java"


# instance fields
.field private final c:Landroid/content/Context;

.field private currentDirectory:Ljava/io/File;

.field private files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field private final filter:Ljava/io/FileFilter;

.field private onMenuPressed:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetonMenuPressed(Lcom/foobnix/pdf/info/presentation/BrowserAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->onMenuPressed:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/FileFilter;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 34
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->files:Ljava/util/List;

    .line 38
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->c:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->filter:Ljava/io/FileFilter;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->files:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getCurrentDirectory()Ljava/io/File;
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->currentDirectory:Ljava/io/File;

    return-object v0
.end method

.method public getItem(I)Lcom/foobnix/dao2/FileMeta;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->files:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 30
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->getItem(I)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 67
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 68
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v4, Lcom/foobnix/pdf/info/R$layout;->browse_item_grid:I

    invoke-virtual {v2, v4, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v4, Lcom/foobnix/pdf/info/R$layout;->browse_item_list:I

    invoke-virtual {v2, v4, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 72
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 75
    sget v2, Lcom/foobnix/pdf/info/R$id;->browserItemIcon:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 76
    sget v4, Lcom/foobnix/pdf/info/R$id;->starIcon:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 78
    iget-object v5, v0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->files:Ljava/util/List;

    move/from16 v6, p1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/foobnix/dao2/FileMeta;

    .line 79
    sget v6, Lcom/foobnix/pdf/info/R$id;->title1:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 80
    sget v7, Lcom/foobnix/pdf/info/R$id;->title2:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 81
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    sget v8, Lcom/foobnix/pdf/info/R$id;->progresLayout:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    const/16 v9, 0x8

    if-eqz v8, :cond_1

    .line 85
    invoke-virtual {v8, v9}, Landroid/view/View;->setVisibility(I)V

    .line 88
    :cond_1
    sget v8, Lcom/foobnix/pdf/info/R$id;->delete:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 90
    invoke-virtual {v8, v9}, Landroid/view/View;->setVisibility(I)V

    .line 93
    :cond_2
    sget v8, Lcom/foobnix/pdf/info/R$id;->browserExt:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 95
    sget v10, Lcom/foobnix/pdf/info/R$id;->itemMenu:I

    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    .line 96
    invoke-static {v10}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 98
    sget v11, Lcom/foobnix/pdf/info/R$id;->infoLayout:I

    invoke-virtual {v1, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 99
    sget v12, Lcom/foobnix/pdf/info/R$id;->browserPath:I

    invoke-virtual {v1, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    const/4 v13, 0x0

    .line 101
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 103
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->currentDirectory:Ljava/io/File;

    invoke-virtual {v15}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const-wide/high16 v15, 0x3ff8000000000000L    # 1.5

    const/16 v17, 0x23

    if-eqz v14, :cond_5

    .line 104
    sget v13, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_649_circle_left:I

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 105
    invoke-static {v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 106
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 108
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    invoke-virtual {v6}, Landroid/widget/TextView;->setSingleLine()V

    .line 110
    invoke-virtual {v11, v9}, Landroid/view/View;->setVisibility(I)V

    .line 111
    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 112
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 114
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 115
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 117
    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 119
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-eqz v4, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->coverBigSize:I

    invoke-static {v4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    goto :goto_1

    :cond_3
    invoke-static/range {v17 .. v17}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    :goto_1
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 120
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-eqz v4, :cond_4

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->coverBigSize:I

    int-to-double v4, v4

    mul-double/2addr v4, v15

    double-to-int v4, v4

    invoke-static {v4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    goto :goto_2

    :cond_4
    invoke-static/range {v17 .. v17}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    :goto_2
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 121
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    .line 122
    :cond_5
    new-instance v14, Ljava/io/File;

    move-wide/from16 p1, v15

    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->isDirectory()Z

    move-result v14

    if-eqz v14, :cond_8

    .line 123
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v13

    iget-boolean v13, v13, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-eqz v13, :cond_6

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v13

    iget v13, v13, Lcom/foobnix/model/AppState;->coverBigSize:I

    invoke-static {v13}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    goto :goto_3

    :cond_6
    invoke-static/range {v17 .. v17}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    :goto_3
    iput v13, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 124
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v13

    iget-boolean v13, v13, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-eqz v13, :cond_7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v13

    iget v13, v13, Lcom/foobnix/model/AppState;->coverBigSize:I

    int-to-double v13, v13

    mul-double v13, v13, p1

    double-to-int v13, v13

    invoke-static {v13}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    goto :goto_4

    :cond_7
    invoke-static/range {v17 .. v17}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    :goto_4
    iput v13, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 125
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-virtual {v6}, Landroid/widget/TextView;->setSingleLine()V

    .line 128
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_145_folder_open:I

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 129
    invoke-static {v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 130
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 132
    invoke-virtual {v11, v9}, Landroid/view/View;->setVisibility(I)V

    .line 133
    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 134
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 135
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 136
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 137
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 139
    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    return-object v1

    .line 142
    :cond_8
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 143
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v14

    iget-boolean v14, v14, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-eqz v14, :cond_9

    .line 144
    invoke-static {v2}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeBig(Landroid/view/View;)V

    .line 145
    invoke-virtual {v2}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    invoke-static {v14}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeBig(Landroid/view/View;)V

    goto :goto_5

    .line 147
    :cond_9
    invoke-static {v2}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeSmall(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;

    .line 148
    invoke-virtual {v2}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    invoke-static {v14}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeSmall(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;

    .line 151
    :goto_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v14

    iget-boolean v14, v14, Lcom/foobnix/model/AppState;->isCropBookCovers:Z

    if-eqz v14, :cond_a

    .line 152
    sget-object v14, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_6

    .line 154
    :cond_a
    sget-object v14, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 157
    :goto_6
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 159
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-eqz v4, :cond_b

    .line 160
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 161
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 163
    :cond_b
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 164
    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 173
    :goto_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isBrowseGrid:Z

    if-nez v4, :cond_c

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->coverSmallSize:I

    const/16 v7, 0x4a

    if-lt v4, v7, :cond_c

    .line 174
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v4, 0x2

    .line 175
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setLines(I)V

    goto :goto_8

    :cond_c
    const/4 v4, 0x1

    .line 177
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 178
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setLines(I)V

    .line 182
    :goto_8
    invoke-virtual {v2}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v13}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 184
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    invoke-virtual {v11, v3}, Landroid/view/View;->setVisibility(I)V

    .line 186
    invoke-virtual {v10, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 187
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 189
    sget v2, Lcom/foobnix/pdf/info/R$id;->browserSize:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 190
    sget v3, Lcom/foobnix/pdf/info/R$id;->browseDate:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 192
    sget v4, Lcom/foobnix/pdf/info/R$id;->itemMenu:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 193
    new-instance v6, Lcom/foobnix/pdf/info/presentation/BrowserAdapter$1;

    invoke-direct {v6, v0}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter$1;-><init>(Lcom/foobnix/pdf/info/presentation/BrowserAdapter;)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getExt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getSizeTxt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getDateTxt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v1
.end method

.method public notifyDataSetChanged()V
    .locals 0

    .line 214
    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setCurrentDirectory(Ljava/io/File;)V
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->filter:Ljava/io/FileFilter;

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    .line 232
    new-instance v1, Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 233
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->currentDirectory:Ljava/io/File;

    .line 234
    new-instance v0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter$2;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter$2;-><init>(Lcom/foobnix/pdf/info/presentation/BrowserAdapter;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 244
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 245
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 247
    :cond_1
    invoke-virtual {p0, v1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->setFiles(Ljava/util/List;)V

    return-void
.end method

.method public setFiles(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 223
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->notifyDataSetInvalidated()V

    return-void
.end method

.method public setOnMenuPressed(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 218
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->onMenuPressed:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method
