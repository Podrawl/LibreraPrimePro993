.class public Lat/stefl/opendocument/java/translator/settings/TranslationSettings;
.super Ljava/lang/Object;
.source "TranslationSettings.java"


# instance fields
.field private backTranslateable:Z

.field private cache:Lat/stefl/opendocument/java/util/FileCache;

.field private imageStoreMode:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

.field private maxRowRepetition:I

.field private maxTableDimension:Lat/stefl/commons/math/vector/Vector2i;

.field private splitPages:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    const v1, 0x7fffffff

    invoke-direct {v0, v1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(I)V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    const/4 v0, -0x1

    .line 20
    iput v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxRowRepetition:I

    return-void
.end method

.method public constructor <init>(Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iget-object v0, p1, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->cache:Lat/stefl/opendocument/java/util/FileCache;

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->cache:Lat/stefl/opendocument/java/util/FileCache;

    .line 25
    iget-object v0, p1, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->imageStoreMode:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->imageStoreMode:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    .line 26
    iget-boolean v0, p1, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->splitPages:Z

    iput-boolean v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->splitPages:Z

    .line 27
    iget-object v0, p1, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    .line 28
    iget v0, p1, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxRowRepetition:I

    iput v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxRowRepetition:I

    .line 29
    iget-boolean p1, p1, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->backTranslateable:Z

    iput-boolean p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->backTranslateable:Z

    return-void
.end method


# virtual methods
.method public getCache()Lat/stefl/opendocument/java/util/FileCache;
    .locals 1

    .line 33
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->cache:Lat/stefl/opendocument/java/util/FileCache;

    return-object v0
.end method

.method public getImageStoreMode()Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;
    .locals 1

    .line 37
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->imageStoreMode:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    return-object v0
.end method

.method public getMaxRowRepetition()I
    .locals 1

    .line 49
    iget v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxRowRepetition:I

    return v0
.end method

.method public getMaxTableDimension()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 45
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public hasMaxRowRepetition()Z
    .locals 2

    .line 53
    iget v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxRowRepetition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isBackTranslateable()Z
    .locals 1

    .line 57
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->backTranslateable:Z

    return v0
.end method

.method public isSplitPages()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->splitPages:Z

    return v0
.end method

.method public setBackTranslateable(Z)V
    .locals 0

    .line 81
    iput-boolean p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->backTranslateable:Z

    return-void
.end method

.method public setCache(Lat/stefl/opendocument/java/util/FileCache;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->cache:Lat/stefl/opendocument/java/util/FileCache;

    return-void
.end method

.method public setImageStoreMode(Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->imageStoreMode:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    return-void
.end method

.method public setMaxRowRepetition(I)V
    .locals 0

    .line 77
    iput p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxRowRepetition:I

    return-void
.end method

.method public setMaxTableDimension(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->maxTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public setSplitPages(Z)V
    .locals 0

    .line 69
    iput-boolean p1, p0, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->splitPages:Z

    return-void
.end method
