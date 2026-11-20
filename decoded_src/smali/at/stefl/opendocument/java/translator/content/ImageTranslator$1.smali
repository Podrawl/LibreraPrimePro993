.class synthetic Lat/stefl/opendocument/java/translator/content/ImageTranslator$1;
.super Ljava/lang/Object;
.source "ImageTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/translator/content/ImageTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$at$stefl$opendocument$java$translator$settings$ImageStoreMode:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 117
    invoke-static {}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->values()[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lat/stefl/opendocument/java/translator/content/ImageTranslator$1;->$SwitchMap$at$stefl$opendocument$java$translator$settings$ImageStoreMode:[I

    :try_start_0
    sget-object v1, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->CACHE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    invoke-virtual {v1}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lat/stefl/opendocument/java/translator/content/ImageTranslator$1;->$SwitchMap$at$stefl$opendocument$java$translator$settings$ImageStoreMode:[I

    sget-object v1, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->INLINE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    invoke-virtual {v1}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
