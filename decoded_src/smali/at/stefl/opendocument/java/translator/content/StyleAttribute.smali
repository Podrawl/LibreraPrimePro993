.class public final enum Lat/stefl/opendocument/java/translator/content/StyleAttribute;
.super Ljava/lang/Enum;
.source "StyleAttribute.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/opendocument/java/translator/content/StyleAttribute;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/opendocument/java/translator/content/StyleAttribute;

.field public static final enum DRAW:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

.field public static final enum DRAW_TEXT:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

.field public static final enum MASTER_PAGE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

.field public static final enum PRESENTATION:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

.field public static final enum TABLE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

.field public static final enum TEXT:Lat/stefl/opendocument/java/translator/content/StyleAttribute;


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lat/stefl/opendocument/java/translator/content/StyleAttribute;
    .locals 6

    .line 3
    sget-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->TEXT:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    sget-object v1, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->TABLE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    sget-object v2, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->PRESENTATION:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    sget-object v3, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->DRAW:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    sget-object v4, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->DRAW_TEXT:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    sget-object v5, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->MASTER_PAGE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    filled-new-array/range {v0 .. v5}, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 5
    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const/4 v1, 0x0

    const-string v2, "text:style-name"

    const-string v3, "TEXT"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->TEXT:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const/4 v1, 0x1

    const-string v2, "table:style-name"

    const-string v3, "TABLE"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->TABLE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const/4 v1, 0x2

    const-string v2, "presentation:style-name"

    const-string v3, "PRESENTATION"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->PRESENTATION:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    .line 6
    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const/4 v1, 0x3

    const-string v2, "draw:style-name"

    const-string v3, "DRAW"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->DRAW:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const/4 v1, 0x4

    const-string v2, "draw:text-style-name"

    const-string v3, "DRAW_TEXT"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->DRAW_TEXT:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    .line 7
    new-instance v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const/4 v1, 0x5

    const-string v2, "draw:master-page-name"

    const-string v3, "MASTER_PAGE"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->MASTER_PAGE:Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    .line 3
    invoke-static {}, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->$values()[Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->$VALUES:[Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 12
    iput-object p3, p0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->name:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/StyleAttribute;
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
    const-class v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    return-object p0
.end method

.method public static values()[Lat/stefl/opendocument/java/translator/content/StyleAttribute;
    .locals 1

    .line 3
    sget-object v0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->$VALUES:[Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    invoke-virtual {v0}, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->name:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/StyleAttribute;->name:Ljava/lang/String;

    return-object v0
.end method
