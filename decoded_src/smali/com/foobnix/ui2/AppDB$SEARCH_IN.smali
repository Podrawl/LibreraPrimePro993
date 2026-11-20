.class public final enum Lcom/foobnix/ui2/AppDB$SEARCH_IN;
.super Ljava/lang/Enum;
.source "AppDB.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/AppDB;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SEARCH_IN"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/foobnix/ui2/AppDB$SEARCH_IN;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum AUTHOR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum GENRE:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum KEYWRODS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum LANGUAGES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum PATH:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum PUBLISHER:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

.field public static final enum YEAR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;


# instance fields
.field private final mode:I

.field private final property:Lorg/greenrobot/greendao/Property;


# direct methods
.method private static synthetic $values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;
    .locals 9

    .line 600
    sget-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->PATH:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v2, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->GENRE:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v3, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->AUTHOR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v4, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v5, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->KEYWRODS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v6, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->LANGUAGES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v7, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->YEAR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v8, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->PUBLISHER:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    filled-new-array/range {v0 .. v8}, [Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 602
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Path:Lorg/greenrobot/greendao/Property;

    const/4 v2, -0x1

    const-string v3, "PATH"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->PATH:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 603
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Sequence:Lorg/greenrobot/greendao/Property;

    const-string v2, "SERIES"

    const/4 v3, 0x1

    const/4 v4, 0x6

    invoke-direct {v0, v2, v3, v1, v4}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 604
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Genre:Lorg/greenrobot/greendao/Property;

    const-string v2, "GENRE"

    const/4 v3, 0x2

    const/4 v5, 0x5

    invoke-direct {v0, v2, v3, v1, v5}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->GENRE:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 605
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Author:Lorg/greenrobot/greendao/Property;

    const-string v2, "AUTHOR"

    const/4 v3, 0x3

    const/4 v6, 0x4

    invoke-direct {v0, v2, v3, v1, v6}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->AUTHOR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 606
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Tag:Lorg/greenrobot/greendao/Property;

    const-string v2, "TAGS"

    const/16 v3, 0x8

    invoke-direct {v0, v2, v6, v1, v3}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 607
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Keyword:Lorg/greenrobot/greendao/Property;

    const/16 v2, 0x9

    const-string v6, "KEYWRODS"

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->KEYWRODS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 608
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Lang:Lorg/greenrobot/greendao/Property;

    const/16 v2, 0xa

    const-string v5, "LANGUAGES"

    invoke-direct {v0, v5, v4, v1, v2}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->LANGUAGES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 609
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Year:Lorg/greenrobot/greendao/Property;

    const/16 v2, 0xb

    const-string v4, "YEAR"

    const/4 v5, 0x7

    invoke-direct {v0, v4, v5, v1, v2}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->YEAR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 610
    new-instance v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    sget-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Publisher:Lorg/greenrobot/greendao/Property;

    const/16 v2, 0xc

    const-string v4, "PUBLISHER"

    invoke-direct {v0, v4, v3, v1, v2}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;-><init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->PUBLISHER:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    .line 600
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->$values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v0

    sput-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->$VALUES:[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILorg/greenrobot/greendao/Property;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/greenrobot/greendao/Property;",
            "I)V"
        }
    .end annotation

    .line 617
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 618
    iput-object p3, p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->property:Lorg/greenrobot/greendao/Property;

    .line 619
    iput p4, p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->mode:I

    return-void
.end method

.method public static getByMode(I)Lcom/foobnix/ui2/AppDB$SEARCH_IN;
    .locals 5

    .line 623
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 624
    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getMode()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 628
    :cond_1
    sget-object p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->AUTHOR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    return-object p0
.end method

.method public static getByPrefix(Ljava/lang/String;)Lcom/foobnix/ui2/AppDB$SEARCH_IN;
    .locals 5

    .line 632
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 633
    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 637
    :cond_1
    sget-object p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->PATH:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/foobnix/ui2/AppDB$SEARCH_IN;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 600
    const-class v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    return-object p0
.end method

.method public static values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;
    .locals 1

    .line 600
    sget-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->$VALUES:[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {v0}, [Lcom/foobnix/ui2/AppDB$SEARCH_IN;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    return-object v0
.end method


# virtual methods
.method public getDotPrefix()Ljava/lang/String;
    .locals 3

    .line 645
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->name()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 649
    iget v0, p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->mode:I

    return v0
.end method

.method public getProperty()Lorg/greenrobot/greendao/Property;
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->property:Lorg/greenrobot/greendao/Property;

    return-object v0
.end method
