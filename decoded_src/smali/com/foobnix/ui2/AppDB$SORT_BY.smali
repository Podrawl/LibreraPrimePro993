.class public final enum Lcom/foobnix/ui2/AppDB$SORT_BY;
.super Ljava/lang/Enum;
.source "AppDB.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/AppDB;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SORT_BY"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/foobnix/ui2/AppDB$SORT_BY;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum AUTHOR:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum DATA:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum EXT:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum FILE_NAME:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum LANGUAGE:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum PAGES:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum PATH:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum PUBLICATION_YEAR:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum PUBLISHER:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum RECENT_TIME:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum SERIES:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum SERIES_INDEX:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum SIZE:Lcom/foobnix/ui2/AppDB$SORT_BY;

.field public static final enum TITLE:Lcom/foobnix/ui2/AppDB$SORT_BY;


# instance fields
.field private final index:I

.field private final property:Lorg/greenrobot/greendao/Property;

.field private final resName:I


# direct methods
.method private static synthetic $values()[Lcom/foobnix/ui2/AppDB$SORT_BY;
    .locals 14

    .line 653
    sget-object v0, Lcom/foobnix/ui2/AppDB$SORT_BY;->PATH:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v1, Lcom/foobnix/ui2/AppDB$SORT_BY;->FILE_NAME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->SIZE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v3, Lcom/foobnix/ui2/AppDB$SORT_BY;->DATA:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v4, Lcom/foobnix/ui2/AppDB$SORT_BY;->TITLE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v5, Lcom/foobnix/ui2/AppDB$SORT_BY;->AUTHOR:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v6, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v7, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES_INDEX:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v8, Lcom/foobnix/ui2/AppDB$SORT_BY;->PAGES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v9, Lcom/foobnix/ui2/AppDB$SORT_BY;->EXT:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v10, Lcom/foobnix/ui2/AppDB$SORT_BY;->LANGUAGE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v11, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLICATION_YEAR:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v12, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLISHER:Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->RECENT_TIME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    filled-new-array/range {v0 .. v13}, [Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 12

    .line 655
    new-instance v0, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v4, Lcom/foobnix/pdf/info/R$string;->folder:I

    sget-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->ParentPath:Lorg/greenrobot/greendao/Property;

    const-string v1, "PATH"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SORT_BY;->PATH:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 656
    new-instance v1, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v5, Lcom/foobnix/pdf/info/R$string;->by_file_name:I

    sget-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->PathTxt:Lorg/greenrobot/greendao/Property;

    const-string v2, "FILE_NAME"

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v1, Lcom/foobnix/ui2/AppDB$SORT_BY;->FILE_NAME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 657
    new-instance v2, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v6, Lcom/foobnix/pdf/info/R$string;->by_size:I

    sget-object v7, Lcom/foobnix/dao2/FileMetaDao$Properties;->Size:Lorg/greenrobot/greendao/Property;

    const-string v3, "SIZE"

    const/4 v4, 0x2

    const/4 v5, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->SIZE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 658
    new-instance v3, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v7, Lcom/foobnix/pdf/info/R$string;->by_date:I

    sget-object v8, Lcom/foobnix/dao2/FileMetaDao$Properties;->Date:Lorg/greenrobot/greendao/Property;

    const-string v4, "DATA"

    const/4 v5, 0x3

    const/4 v6, 0x3

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v3, Lcom/foobnix/ui2/AppDB$SORT_BY;->DATA:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 659
    new-instance v4, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v8, Lcom/foobnix/pdf/info/R$string;->by_title:I

    sget-object v9, Lcom/foobnix/dao2/FileMetaDao$Properties;->Title:Lorg/greenrobot/greendao/Property;

    const-string v5, "TITLE"

    const/4 v6, 0x4

    const/4 v7, 0x4

    invoke-direct/range {v4 .. v9}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v4, Lcom/foobnix/ui2/AppDB$SORT_BY;->TITLE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 660
    new-instance v5, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v9, Lcom/foobnix/pdf/info/R$string;->by_author:I

    sget-object v10, Lcom/foobnix/dao2/FileMetaDao$Properties;->Author:Lorg/greenrobot/greendao/Property;

    const-string v6, "AUTHOR"

    const/4 v7, 0x5

    const/4 v8, 0x5

    invoke-direct/range {v5 .. v10}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v5, Lcom/foobnix/ui2/AppDB$SORT_BY;->AUTHOR:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 661
    new-instance v6, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v10, Lcom/foobnix/pdf/info/R$string;->by_series:I

    sget-object v11, Lcom/foobnix/dao2/FileMetaDao$Properties;->Sequence:Lorg/greenrobot/greendao/Property;

    const-string v7, "SERIES"

    const/4 v8, 0x6

    const/4 v9, 0x6

    invoke-direct/range {v6 .. v11}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v6, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 662
    new-instance v0, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v4, Lcom/foobnix/pdf/info/R$string;->by_number_in_serie:I

    sget-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->SIndex:Lorg/greenrobot/greendao/Property;

    const-string v1, "SERIES_INDEX"

    const/4 v2, 0x7

    const/4 v3, 0x7

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v0, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES_INDEX:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 663
    new-instance v1, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v5, Lcom/foobnix/pdf/info/R$string;->by_number_of_pages:I

    sget-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->Pages:Lorg/greenrobot/greendao/Property;

    const-string v2, "PAGES"

    const/16 v3, 0x8

    const/16 v4, 0x8

    invoke-direct/range {v1 .. v6}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v1, Lcom/foobnix/ui2/AppDB$SORT_BY;->PAGES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 664
    new-instance v2, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v6, Lcom/foobnix/pdf/info/R$string;->by_extension:I

    sget-object v7, Lcom/foobnix/dao2/FileMetaDao$Properties;->Ext:Lorg/greenrobot/greendao/Property;

    const-string v3, "EXT"

    const/16 v4, 0x9

    const/16 v5, 0x9

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->EXT:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 665
    new-instance v3, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v7, Lcom/foobnix/pdf/info/R$string;->language:I

    sget-object v8, Lcom/foobnix/dao2/FileMetaDao$Properties;->Lang:Lorg/greenrobot/greendao/Property;

    const-string v4, "LANGUAGE"

    const/16 v5, 0xa

    const/16 v6, 0xa

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v3, Lcom/foobnix/ui2/AppDB$SORT_BY;->LANGUAGE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 666
    new-instance v4, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v8, Lcom/foobnix/pdf/info/R$string;->publication_date:I

    sget-object v9, Lcom/foobnix/dao2/FileMetaDao$Properties;->Year:Lorg/greenrobot/greendao/Property;

    const-string v5, "PUBLICATION_YEAR"

    const/16 v6, 0xb

    const/16 v7, 0xb

    invoke-direct/range {v4 .. v9}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v4, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLICATION_YEAR:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 667
    new-instance v5, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v9, Lcom/foobnix/pdf/info/R$string;->publisher:I

    sget-object v10, Lcom/foobnix/dao2/FileMetaDao$Properties;->Publisher:Lorg/greenrobot/greendao/Property;

    const-string v6, "PUBLISHER"

    const/16 v7, 0xc

    const/16 v8, 0xc

    invoke-direct/range {v5 .. v10}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v5, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLISHER:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 668
    new-instance v6, Lcom/foobnix/ui2/AppDB$SORT_BY;

    sget v10, Lcom/foobnix/pdf/info/R$string;->recent:I

    sget-object v11, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentTime:Lorg/greenrobot/greendao/Property;

    const-string v7, "RECENT_TIME"

    const/16 v8, 0xd

    const/16 v9, 0xd

    invoke-direct/range {v6 .. v11}, Lcom/foobnix/ui2/AppDB$SORT_BY;-><init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V

    sput-object v6, Lcom/foobnix/ui2/AppDB$SORT_BY;->RECENT_TIME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    .line 653
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SORT_BY;->$values()[Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object v0

    sput-object v0, Lcom/foobnix/ui2/AppDB$SORT_BY;->$VALUES:[Lcom/foobnix/ui2/AppDB$SORT_BY;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIILorg/greenrobot/greendao/Property;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lorg/greenrobot/greendao/Property;",
            ")V"
        }
    .end annotation

    .line 675
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 676
    iput p3, p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->index:I

    .line 677
    iput p4, p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->resName:I

    .line 678
    iput-object p5, p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->property:Lorg/greenrobot/greendao/Property;

    return-void
.end method

.method public static getByID(I)Lcom/foobnix/ui2/AppDB$SORT_BY;
    .locals 5

    .line 682
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SORT_BY;->values()[Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 683
    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 687
    :cond_1
    sget-object p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->PATH:Lcom/foobnix/ui2/AppDB$SORT_BY;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/foobnix/ui2/AppDB$SORT_BY;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 653
    const-class v0, Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/foobnix/ui2/AppDB$SORT_BY;

    return-object p0
.end method

.method public static values()[Lcom/foobnix/ui2/AppDB$SORT_BY;
    .locals 1

    .line 653
    sget-object v0, Lcom/foobnix/ui2/AppDB$SORT_BY;->$VALUES:[Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v0}, [Lcom/foobnix/ui2/AppDB$SORT_BY;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/foobnix/ui2/AppDB$SORT_BY;

    return-object v0
.end method


# virtual methods
.method public getIndex()I
    .locals 1

    .line 692
    iget v0, p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->index:I

    return v0
.end method

.method public getProperty()Lorg/greenrobot/greendao/Property;
    .locals 1

    .line 700
    iget-object v0, p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->property:Lorg/greenrobot/greendao/Property;

    return-object v0
.end method

.method public getResName()I
    .locals 1

    .line 696
    iget v0, p0, Lcom/foobnix/ui2/AppDB$SORT_BY;->resName:I

    return v0
.end method
