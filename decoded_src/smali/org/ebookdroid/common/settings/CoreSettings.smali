.class public Lorg/ebookdroid/common/settings/CoreSettings;
.super Ljava/lang/Object;
.source "CoreSettings.java"


# static fields
.field private static current:Lorg/ebookdroid/common/settings/CoreSettings;


# instance fields
.field public animateScrolling:Z

.field public bitmapFileringEnabled:Z

.field public bitmapSize:I

.field public decodingThreadPriority:I

.field public djvuRenderingMode:I

.field public drawThreadPriority:I

.field public fullScreen:Z

.field public pagesInMemory:I

.field public reloadDuringZoom:Z

.field public showAnimIcon:Z

.field public tapsEnabled:Z

.field public textureReuseEnabled:Z


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lorg/ebookdroid/common/settings/CoreSettings;->fullScreen:Z

    .line 36
    iput-boolean v0, p0, Lorg/ebookdroid/common/settings/CoreSettings;->showAnimIcon:Z

    const/4 v1, 0x1

    .line 39
    iput-boolean v1, p0, Lorg/ebookdroid/common/settings/CoreSettings;->animateScrolling:Z

    const/4 v1, 0x2

    .line 42
    iput v1, p0, Lorg/ebookdroid/common/settings/CoreSettings;->pagesInMemory:I

    const/16 v1, 0xa

    .line 43
    iput v1, p0, Lorg/ebookdroid/common/settings/CoreSettings;->decodingThreadPriority:I

    const/4 v2, 0x5

    .line 44
    iput v2, p0, Lorg/ebookdroid/common/settings/CoreSettings;->drawThreadPriority:I

    .line 46
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenMinWH()I

    move-result v2

    const/16 v3, 0x320

    if-ge v2, v3, :cond_0

    const/16 v1, 0x9

    :cond_0
    iput v1, p0, Lorg/ebookdroid/common/settings/CoreSettings;->bitmapSize:I

    .line 47
    iput-boolean v0, p0, Lorg/ebookdroid/common/settings/CoreSettings;->bitmapFileringEnabled:Z

    .line 48
    iput-boolean v0, p0, Lorg/ebookdroid/common/settings/CoreSettings;->textureReuseEnabled:Z

    .line 49
    iput-boolean v0, p0, Lorg/ebookdroid/common/settings/CoreSettings;->reloadDuringZoom:Z

    .line 52
    iput v0, p0, Lorg/ebookdroid/common/settings/CoreSettings;->djvuRenderingMode:I

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "bitmapSize"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static get()Lorg/ebookdroid/common/settings/CoreSettings;
    .locals 1

    .line 59
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lorg/ebookdroid/common/settings/CoreSettings;
    .locals 1

    .line 63
    sget-object v0, Lorg/ebookdroid/common/settings/CoreSettings;->current:Lorg/ebookdroid/common/settings/CoreSettings;

    if-nez v0, :cond_0

    .line 64
    new-instance v0, Lorg/ebookdroid/common/settings/CoreSettings;

    invoke-direct {v0}, Lorg/ebookdroid/common/settings/CoreSettings;-><init>()V

    sput-object v0, Lorg/ebookdroid/common/settings/CoreSettings;->current:Lorg/ebookdroid/common/settings/CoreSettings;

    .line 66
    :cond_0
    sget-object v0, Lorg/ebookdroid/common/settings/CoreSettings;->current:Lorg/ebookdroid/common/settings/CoreSettings;

    return-object v0
.end method
