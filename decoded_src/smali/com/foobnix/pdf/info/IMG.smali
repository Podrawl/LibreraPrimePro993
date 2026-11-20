.class public Lcom/foobnix/pdf/info/IMG;
.super Ljava/lang/Object;
.source "IMG.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/IMG$ResourceReady;
    }
.end annotation


# static fields
.field public static final AUTOMATIC1:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.field public static final TWO_LINE_COVER_SIZE:I = 0x4a

.field public static final WIDTH_DK:F = 1.4f

.field public static bookBGNoMark:Landroid/graphics/drawable/Drawable;

.field public static bookBGWithMark:Landroid/graphics/drawable/Drawable;

.field public static context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 195
    new-instance v0, Lcom/foobnix/pdf/info/IMG$2;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/IMG$2;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/IMG;->AUTOMATIC1:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alphaColor(ILjava/lang/String;)I
    .locals 2

    .line 100
    :try_start_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    mul-int/lit16 p0, p0, 0xff

    .line 101
    div-int/lit8 p0, p0, 0x64

    .line 102
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, -0x1

    return p0
.end method

.method public static clear(Landroid/content/Context;Lcom/bumptech/glide/request/target/Target;)V
    .locals 2

    .line 151
    const-string v0, "Glide-clear"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 153
    :try_start_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/bumptech/glide/RequestManager;->clear(Lcom/bumptech/glide/request/target/Target;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 155
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static clear(Landroid/widget/ImageView;)V
    .locals 2

    .line 140
    :try_start_0
    const-string v0, "Glide-clear"

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 141
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 142
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 143
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/IMG;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/RequestManager;->clear(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 146
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static clearCache(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static clearDiscCache()V
    .locals 2

    .line 161
    const-string v0, "Bitmap-test-2 clearDiscCache"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "clearDiscCache"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 162
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/pdf/info/IMG$1;

    invoke-direct {v1}, Lcom/foobnix/pdf/info/IMG$1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static clearMemoryCache()V
    .locals 2

    .line 109
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 110
    const-string v0, "Bitmap-test-2 clearMemoryCache"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "clearMemoryCache"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 111
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Lcom/bumptech/glide/Glide;->clearMemory()V

    :cond_0
    return-void
.end method

.method public static getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/foobnix/pdf/info/IMG$ResourceReady;",
            ")",
            "Lcom/bumptech/glide/RequestBuilder<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 221
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->getImageSize()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 222
    invoke-static {p1, v1, v0, v2}, Lcom/foobnix/pdf/info/IMG;->toUrl(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object p1

    .line 223
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    .line 224
    invoke-virtual {p0}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    .line 225
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    .line 226
    invoke-virtual {p0, v0}, Lcom/bumptech/glide/RequestBuilder;->override(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/RequestBuilder;

    .line 227
    invoke-virtual {p0, v2}, Lcom/bumptech/glide/RequestBuilder;->onlyRetrieveFromCache(Z)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/RequestBuilder;

    sget-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->RESOURCE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 228
    invoke-virtual {p0, v0}, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/RequestBuilder;

    new-instance v0, Lcom/bumptech/glide/signature/ObjectKey;

    .line 230
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/bumptech/glide/signature/ObjectKey;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/RequestBuilder;->signature(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p0

    check-cast p0, Lcom/bumptech/glide/RequestBuilder;

    new-instance p1, Lcom/foobnix/pdf/info/IMG$3;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/info/IMG$3;-><init>(Lcom/foobnix/pdf/info/IMG$ResourceReady;)V

    .line 231
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/RequestBuilder;->listener(Lcom/bumptech/glide/request/RequestListener;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p0

    return-object p0
.end method

.method public static getCoverUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 193
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->getImageSize()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-static {p0, v2, v0, v1}, Lcom/foobnix/pdf/info/IMG;->toUrl(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getImageSize()I
    .locals 2

    .line 55
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->coverSmallSize:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->coverBigSize:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    return v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 47
    sput-object p0, Lcom/foobnix/pdf/info/IMG;->context:Landroid/content/Context;

    .line 49
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->bookeffect2:I

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/IMG;->bookBGWithMark:Landroid/graphics/drawable/Drawable;

    .line 50
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->bookeffect1:I

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    sput-object p0, Lcom/foobnix/pdf/info/IMG;->bookBGNoMark:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public static pauseRequests(Landroid/content/Context;)V
    .locals 1

    .line 129
    const-string v0, "Glide-pause"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static resumeRequests(Landroid/content/Context;)V
    .locals 1

    .line 134
    const-string v0, "Glide-resume"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static toUrl(Ljava/lang/String;IIZ)Ljava/lang/String;
    .locals 9

    .line 255
    new-instance v0, Lcom/foobnix/pdf/info/PageUrl;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/PageUrl;-><init>(Ljava/lang/String;IIIZZIZ)V

    const/4 p0, 0x0

    .line 256
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/PageUrl;->setUnic(I)V

    if-eqz p3, :cond_0

    .line 258
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 259
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isBookCoverEffect:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->sortByBrowse:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->hash()I

    move-result p1

    add-int/2addr p0, p1

    iput p0, v0, Lcom/foobnix/pdf/info/PageUrl;->hash:I

    goto :goto_0

    .line 261
    :cond_0
    iput p0, v0, Lcom/foobnix/pdf/info/PageUrl;->hash:I

    .line 263
    :goto_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/PageUrl;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static updateImageSizeBig(Landroid/view/View;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 79
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 84
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->coverBigSize:I

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 85
    iget v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v0, v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1
    :goto_0
    return-void
.end method

.method public static updateImageSizeBig(Landroid/view/View;I)V
    .locals 1

    if-eqz p0, :cond_1

    .line 89
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 94
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 95
    iget p1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float p1, p1

    const v0, 0x3fb33333    # 1.4f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1
    :goto_0
    return-void
.end method

.method public static updateImageSizeSmall(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    if-eqz p0, :cond_1

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 63
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->coverSmallSize:I

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 64
    iget v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v0, v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static updateImageSizeSmallDir(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;
    .locals 4

    if-eqz p0, :cond_1

    .line 69
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 73
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->coverSmallSize:I

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    div-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 74
    iget v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v0, v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    .locals 1

    .line 117
    instance-of v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    if-eqz v0, :cond_0

    .line 118
    check-cast p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    return-object p0

    .line 119
    :cond_0
    instance-of v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    if-eqz v0, :cond_1

    .line 120
    check-cast p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    return-object p0

    .line 121
    :cond_1
    instance-of v0, p0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v0, :cond_2

    .line 122
    check-cast p0, Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    return-object p0

    .line 124
    :cond_2
    sget-object p0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object p0

    return-object p0
.end method
