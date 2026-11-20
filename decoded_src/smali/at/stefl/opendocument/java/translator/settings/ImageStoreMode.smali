.class public final enum Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;
.super Ljava/lang/Enum;
.source "ImageStoreMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

.field public static final enum CACHE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

.field public static final enum INLINE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;


# direct methods
.method private static synthetic $values()[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;
    .locals 2

    .line 3
    sget-object v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->INLINE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    sget-object v1, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->CACHE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    filled-new-array {v0, v1}, [Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    const-string v1, "INLINE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->INLINE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    new-instance v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    const-string v1, "CACHE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->CACHE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    .line 3
    invoke-static {}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->$values()[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->$VALUES:[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 3
    const-class v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    return-object p0
.end method

.method public static values()[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;
    .locals 1

    .line 3
    sget-object v0, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->$VALUES:[Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    invoke-virtual {v0}, [Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    return-object v0
.end method
