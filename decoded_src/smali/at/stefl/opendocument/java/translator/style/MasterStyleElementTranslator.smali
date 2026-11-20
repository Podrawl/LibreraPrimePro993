.class public Lat/stefl/opendocument/java/translator/style/MasterStyleElementTranslator;
.super Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;
.source "MasterStyleElementTranslator.java"


# static fields
.field private static final DEFAULT_PARENT_ATTRIBUTES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PAGE_LAYOUT_NAME:Ljava/lang/String; = "style:page-layout-name"


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Ljava/util/LinkedHashSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(I)V

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "style:page-layout-name"

    aput-object v3, v1, v2

    .line 13
    invoke-static {v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sput-object v0, Lat/stefl/opendocument/java/translator/style/MasterStyleElementTranslator;->DEFAULT_PARENT_ATTRIBUTES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 16
    sget-object v0, Lat/stefl/opendocument/java/translator/style/MasterStyleElementTranslator;->DEFAULT_PARENT_ATTRIBUTES:Ljava/util/Set;

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;-><init>(Ljava/util/Set;)V

    return-void
.end method
