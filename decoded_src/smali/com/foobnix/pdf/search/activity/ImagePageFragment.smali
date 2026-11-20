.class public Lcom/foobnix/pdf/search/activity/ImagePageFragment;
.super Landroidx/fragment/app/Fragment;
.source "ImagePageFragment.java"


# static fields
.field public static final IS_TEXTFORMAT:Ljava/lang/String; = "isTEXT"

.field public static final PAGE_PATH:Ljava/lang/String; = "pagePath"

.field public static final POS:Ljava/lang/String; = "pos"

.field public static volatile count:I


# instance fields
.field callback:Ljava/lang/Runnable;

.field fistTime:Z

.field handler:Landroid/os/Handler;

.field private image:Lcom/foobnix/pdf/search/activity/PageImaveView;

.field lifeTime:J

.field loadImageId:I

.field page:I

.field submit:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field target:Lcom/bumptech/glide/request/target/CustomTarget;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/request/target/CustomTarget<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private text:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetimage(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Lcom/foobnix/pdf/search/activity/PageImaveView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettext(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->text:Landroid/widget/TextView;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-wide/16 v0, 0x0

    .line 42
    iput-wide v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->lifeTime:J

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->fistTime:Z

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->target:Lcom/bumptech/glide/request/target/CustomTarget;

    .line 49
    new-instance v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$1;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->callback:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .locals 2

    .line 63
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "pagePath"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPriority()I
    .locals 2

    .line 218
    sget v0, Lcom/foobnix/pdf/search/activity/PageImageState;->currentPage:I

    iget v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public loadImageGlide()V
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 175
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$5;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->target:Lcom/bumptech/glide/request/target/CustomTarget;

    .line 190
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Glide-load-into"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 191
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/IMG;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 193
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 194
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->target:Lcom/bumptech/glide/request/target/CustomTarget;

    .line 195
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method

.method public loadImageGlide2()V
    .locals 4

    .line 138
    new-instance v0, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$4;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V

    .line 168
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroidx/loader/app/LoaderManager;->getInstance(Landroidx/lifecycle/LifecycleOwner;)Landroidx/loader/app/LoaderManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/loader/content/Loader;->forceLoad()V

    return-void
.end method

.method public loadImageGlide21()V
    .locals 2

    .line 108
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorServiceSingle:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$3;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->submit:Ljava/util/concurrent/Future;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 68
    sget p3, Lcom/foobnix/pdf/info/R$layout;->page_n:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 70
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "pos"

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    .line 73
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->text:Landroid/widget/TextView;

    .line 74
    sget p2, Lcom/foobnix/pdf/info/R$id;->myImage1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    .line 76
    iget p3, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    invoke-virtual {p2, p3}, Lcom/foobnix/pdf/search/activity/PageImaveView;->setPageNumber(I)V

    .line 77
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->text:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget v0, Lcom/foobnix/pdf/info/R$string;->page:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->text:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextColor()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->handler:Landroid/os/Handler;

    .line 83
    new-instance p3, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;

    invoke-direct {p3, p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment$2;-><init>(Lcom/foobnix/pdf/search/activity/ImagePageFragment;)V

    const-wide/16 v0, 0x96

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 100
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->lifeTime:J

    return-object p1
.end method

.method public onDestroyView()V
    .locals 5

    .line 225
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 226
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "loadImageGlide-onDestroyView"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 236
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 237
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->target:Lcom/bumptech/glide/request/target/CustomTarget;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/IMG;->clear(Landroid/content/Context;Lcom/bumptech/glide/request/target/Target;)V

    goto :goto_0

    .line 238
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 239
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->target:Lcom/bumptech/glide/request/target/CustomTarget;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/IMG;->clear(Landroid/content/Context;Lcom/bumptech/glide/request/target/Target;)V

    .line 243
    :cond_1
    :goto_0
    iget v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->lifeTime:J

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "Lifi Time: "

    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ImagePageFragment1 onDetach "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 244
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 245
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 247
    :cond_2
    iput-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 200
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 201
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {v0}, Lcom/foobnix/sys/ClickUtils;->init()V

    const/16 v0, 0xa

    .line 204
    new-array v0, v0, [F

    .line 205
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    if-eqz v1, :cond_0

    .line 206
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x0

    .line 207
    aget v0, v0, v1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 208
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 209
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->image:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->autoFit()V

    .line 210
    iget v0, p0, Lcom/foobnix/pdf/search/activity/ImagePageFragment;->page:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "fonResume-autofit"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
