.class public Lorg/ebookdroid/core/models/DocumentModel;
.super Lorg/emdev/utils/listeners/ListenerProxy;
.source "DocumentModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/models/DocumentModel$PageIterator;
    }
.end annotation


# static fields
.field private static final EMPTY_PAGES:[Lorg/ebookdroid/core/Page;


# instance fields
.field private final context:Lorg/ebookdroid/core/codec/CodecContext;

.field protected currentIndex:Lorg/ebookdroid/core/PageIndex;

.field public final decodeService:Lorg/ebookdroid/core/DecodeService;

.field private pages:[Lorg/ebookdroid/core/Page;


# direct methods
.method static bridge synthetic -$$Nest$fgetpages(Lorg/ebookdroid/core/models/DocumentModel;)[Lorg/ebookdroid/core/Page;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 44
    new-array v0, v0, [Lorg/ebookdroid/core/Page;

    sput-object v0, Lorg/ebookdroid/core/models/DocumentModel;->EMPTY_PAGES:[Lorg/ebookdroid/core/Page;

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/BookType;Lorg/ebookdroid/ui/viewer/IView;)V
    .locals 3

    const/4 v0, 0x1

    .line 51
    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Lorg/ebookdroid/core/events/CurrentPageListener;

    aput-object v2, v0, v1

    invoke-direct {p0, v0}, Lorg/emdev/utils/listeners/ListenerProxy;-><init>([Ljava/lang/Class;)V

    .line 42
    sget-object v0, Lorg/ebookdroid/core/PageIndex;->FIRST:Lorg/ebookdroid/core/PageIndex;

    iput-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    .line 48
    sget-object v0, Lorg/ebookdroid/core/models/DocumentModel;->EMPTY_PAGES:[Lorg/ebookdroid/core/Page;

    iput-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    .line 52
    const-string v0, "Document activityType Type"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 55
    :try_start_0
    invoke-static {p1}, Lorg/ebookdroid/BookType;->getCodecContextByType(Lorg/ebookdroid/BookType;)Lorg/ebookdroid/core/codec/CodecContext;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel;->context:Lorg/ebookdroid/core/codec/CodecContext;

    .line 56
    const-string v0, "Document context Type"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 57
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-direct {v0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase;-><init>(Lorg/ebookdroid/core/codec/CodecContext;Lorg/ebookdroid/ui/viewer/IView;)V

    iput-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 59
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_0
    const/4 p1, 0x0

    .line 62
    iput-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel;->context:Lorg/ebookdroid/core/codec/CodecContext;

    .line 63
    new-instance p1, Lorg/ebookdroid/core/DecodeServiceStub;

    invoke-direct {p1}, Lorg/ebookdroid/core/DecodeServiceStub;-><init>()V

    iput-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    return-void
.end method

.method private retrievePagesInfo(Lorg/ebookdroid/ui/viewer/IActivityController;Lcom/foobnix/model/AppBook;Lorg/emdev/ui/progress/IProgressIndicator;)[Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 4

    .line 227
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object p1

    .line 228
    invoke-interface {p1}, Lorg/ebookdroid/core/DecodeService;->getPageCount()I

    move-result p1

    const/4 p3, 0x0

    if-gtz p1, :cond_0

    .line 230
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils;->emptyAllCacheDirs()V

    return-object p3

    .line 235
    :cond_0
    iget-object v0, p2, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/ebookdroid/common/cache/PageCacheFile;->getPageFile(Ljava/lang/String;I)Lorg/ebookdroid/common/cache/PageCacheFile;

    move-result-object v0

    const/4 v1, 0x0

    .line 238
    :try_start_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    iget-object v3, p2, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    .line 239
    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 241
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/foobnix/dao2/FileMeta;->setPages(Ljava/lang/Integer;)V

    .line 242
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    .line 243
    invoke-virtual {v3, v2}, Lcom/foobnix/ui2/AppDB;->save(Lcom/foobnix/dao2/FileMeta;)V

    .line 244
    const-string v2, "update openDocument.getPageCount()"

    iget-object p2, p2, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 247
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 250
    :cond_1
    :goto_0
    invoke-static {v0}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->exists(Lorg/ebookdroid/common/cache/PageCacheFile;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 251
    invoke-virtual {v0}, Lorg/ebookdroid/common/cache/PageCacheFile;->load()[Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 252
    array-length p2, p1

    iget-object v2, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v2}, Lorg/ebookdroid/core/DecodeService;->getPageCount()I

    move-result v2

    if-ne p2, v2, :cond_2

    return-object p1

    .line 257
    :cond_2
    iget-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {p1}, Lorg/ebookdroid/core/DecodeService;->getPageCount()I

    move-result p1

    new-array p2, p1, [Lorg/ebookdroid/core/codec/CodecPageInfo;

    .line 258
    iget-object v2, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v2}, Lorg/ebookdroid/core/DecodeService;->getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object v2

    :goto_1
    if-ge v1, p1, :cond_5

    .line 261
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_3

    return-object p3

    :cond_3
    if-eqz v2, :cond_4

    move-object v3, v2

    goto :goto_2

    .line 264
    :cond_4
    iget-object v3, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v3, v1}, Lorg/ebookdroid/core/DecodeService;->getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object v3

    :goto_2
    aput-object v3, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 268
    :cond_5
    invoke-static {v0, p2}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->save(Lorg/ebookdroid/common/cache/PageCacheFile;[Lorg/ebookdroid/core/codec/CodecPageInfo;)V

    return-object p2
.end method


# virtual methods
.method public getCurrentDocPageIndex()I
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    return v0
.end method

.method public getCurrentIndex()Lorg/ebookdroid/core/PageIndex;
    .locals 1

    .line 149
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    return-object v0
.end method

.method public getCurrentPageObject()Lorg/ebookdroid/core/Page;
    .locals 1

    .line 126
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentViewPageIndex()I
    .locals 1

    .line 153
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    return v0
.end method

.method public getLastPageObject()Lorg/ebookdroid/core/Page;
    .locals 1

    .line 135
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    return-object v0
.end method

.method public getPageByDocIndex(I)Lorg/ebookdroid/core/Page;
    .locals 5

    .line 112
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 113
    iget-object v4, v3, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v4, v4, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    if-ne v4, p1, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPageCount()I
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->length([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getPageObject(I)Lorg/ebookdroid/core/Page;
    .locals 2

    .line 108
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPages(I)Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Iterable<",
            "Lorg/ebookdroid/core/Page;",
            ">;"
        }
    .end annotation

    .line 79
    new-instance v0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;

    iget-object v1, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    array-length v1, v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v1, v2}, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;-><init>(Lorg/ebookdroid/core/models/DocumentModel;IILorg/ebookdroid/core/models/DocumentModel-IA;)V

    return-object v0
.end method

.method public getPages(II)Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/lang/Iterable<",
            "Lorg/ebookdroid/core/Page;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;

    iget-object v1, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    array-length v1, v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;-><init>(Lorg/ebookdroid/core/models/DocumentModel;IILorg/ebookdroid/core/models/DocumentModel-IA;)V

    return-object v0
.end method

.method public getPages()[Lorg/ebookdroid/core/Page;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    return-object v0
.end method

.method public getPercentRead()D
    .locals 4

    .line 162
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    int-to-double v0, v0

    const-wide v2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    add-double/2addr v0, v2

    invoke-virtual {p0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public initPages(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/emdev/ui/progress/IProgressIndicator;)V
    .locals 9

    .line 173
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/DocumentModel;->recyclePages()V

    .line 175
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    if-eqz p1, :cond_6

    if-eqz v0, :cond_6

    .line 177
    iget-object v1, p0, Lorg/ebookdroid/core/models/DocumentModel;->context:Lorg/ebookdroid/core/codec/CodecContext;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 181
    :cond_0
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    .line 183
    new-instance v2, Lorg/ebookdroid/core/codec/CodecPageInfo;

    invoke-direct {v2}, Lorg/ebookdroid/core/codec/CodecPageInfo;-><init>()V

    .line 184
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getWidth()I

    move-result v3

    iput v3, v2, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    .line 185
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getHeight()I

    move-result v1

    iput v1, v2, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    .line 187
    iget v1, v2, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v3, v2, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "initPages"

    invoke-static {v3, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 192
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 193
    invoke-direct {p0, p1, v0, p2}, Lorg/ebookdroid/core/models/DocumentModel;->retrievePagesInfo(Lorg/ebookdroid/ui/viewer/IActivityController;Lcom/foobnix/model/AppBook;Lorg/emdev/ui/progress/IProgressIndicator;)[Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object p2

    const/4 v0, 0x0

    move v3, v0

    .line 195
    :goto_0
    array-length v4, p2

    if-ge v0, v4, :cond_5

    .line 196
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_3

    .line 199
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v4, :cond_3

    .line 200
    aget-object v4, p2, v0

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    move-object v4, v2

    .line 202
    :goto_1
    new-instance v5, Lorg/ebookdroid/core/Page;

    new-instance v6, Lorg/ebookdroid/core/PageIndex;

    add-int/lit8 v7, v3, 0x1

    invoke-direct {v6, v0, v3}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    sget-object v3, Lorg/ebookdroid/common/settings/types/PageType;->FULL_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    invoke-direct {v5, p1, v6, v3, v4}, Lorg/ebookdroid/core/Page;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/core/PageIndex;Lorg/ebookdroid/common/settings/types/PageType;Lorg/ebookdroid/core/codec/CodecPageInfo;)V

    .line 203
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v7

    goto :goto_2

    .line 206
    :cond_3
    new-instance v4, Lorg/ebookdroid/core/Page;

    new-instance v5, Lorg/ebookdroid/core/PageIndex;

    add-int/lit8 v6, v3, 0x1

    invoke-direct {v5, v0, v3}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    sget-object v7, Lorg/ebookdroid/common/settings/types/PageType;->LEFT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    aget-object v8, p2, v0

    invoke-direct {v4, p1, v5, v7, v8}, Lorg/ebookdroid/core/Page;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/core/PageIndex;Lorg/ebookdroid/common/settings/types/PageType;Lorg/ebookdroid/core/codec/CodecPageInfo;)V

    .line 208
    new-instance v5, Lorg/ebookdroid/core/Page;

    new-instance v7, Lorg/ebookdroid/core/PageIndex;

    add-int/lit8 v3, v3, 0x2

    invoke-direct {v7, v0, v6}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    sget-object v6, Lorg/ebookdroid/common/settings/types/PageType;->RIGHT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    aget-object v8, p2, v0

    invoke-direct {v5, p1, v7, v6, v8}, Lorg/ebookdroid/core/Page;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/core/PageIndex;Lorg/ebookdroid/common/settings/types/PageType;Lorg/ebookdroid/core/codec/CodecPageInfo;)V

    .line 211
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isCutRTL:Z

    if-eqz v6, :cond_4

    .line 212
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 215
    :cond_4
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 220
    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Lorg/ebookdroid/core/Page;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/ebookdroid/core/Page;

    iput-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    :cond_6
    :goto_3
    return-void
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 68
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v0, p1, p2}, Lorg/ebookdroid/core/DecodeService;->open(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 69
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid file:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public recycle()Z
    .locals 2

    .line 91
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v0}, Lorg/ebookdroid/core/DecodeService;->recycle()V

    .line 92
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/DocumentModel;->recyclePages()V

    .line 93
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    sget-object v1, Lorg/ebookdroid/core/models/DocumentModel;->EMPTY_PAGES:[Lorg/ebookdroid/core/Page;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public recyclePages()V
    .locals 5

    .line 97
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->isNotEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 99
    iget-object v1, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 100
    invoke-virtual {v4, v0}, Lorg/ebookdroid/core/Page;->recycle(Ljava/util/List;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 102
    :cond_0
    invoke-static {v0}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    .line 104
    :cond_1
    sget-object v0, Lorg/ebookdroid/core/models/DocumentModel;->EMPTY_PAGES:[Lorg/ebookdroid/core/Page;

    iput-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->pages:[Lorg/ebookdroid/core/Page;

    return-void
.end method

.method public setCurrentPageByFirstVisible(II)V
    .locals 0

    .line 166
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 168
    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/models/DocumentModel;->setCurrentPageIndex(Lorg/ebookdroid/core/PageIndex;I)V

    :cond_0
    return-void
.end method

.method public setCurrentPageIndex(Lorg/ebookdroid/core/PageIndex;I)V
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 141
    iput-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel;->currentIndex:Lorg/ebookdroid/core/PageIndex;

    .line 143
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/DocumentModel;->getListener()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/events/CurrentPageListener;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    .line 144
    invoke-interface {v0, p1, p2}, Lorg/ebookdroid/core/events/CurrentPageListener;->currentPageChanged(II)V

    :cond_0
    return-void
.end method
