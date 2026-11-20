.class public Lcom/foobnix/dao2/FileMetaDao$Properties;
.super Ljava/lang/Object;
.source "FileMetaDao.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/dao2/FileMetaDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Properties"
.end annotation


# static fields
.field public static final Annotation:Lorg/greenrobot/greendao/Property;

.field public static final Author:Lorg/greenrobot/greendao/Property;

.field public static final Child:Lorg/greenrobot/greendao/Property;

.field public static final CusType:Lorg/greenrobot/greendao/Property;

.field public static final Date:Lorg/greenrobot/greendao/Property;

.field public static final DateTxt:Lorg/greenrobot/greendao/Property;

.field public static final Ext:Lorg/greenrobot/greendao/Property;

.field public static final FilesCount:Lorg/greenrobot/greendao/Property;

.field public static final Genre:Lorg/greenrobot/greendao/Property;

.field public static final IsRecent:Lorg/greenrobot/greendao/Property;

.field public static final IsRecentProgress:Lorg/greenrobot/greendao/Property;

.field public static final IsRecentTime:Lorg/greenrobot/greendao/Property;

.field public static final IsSearchBook:Lorg/greenrobot/greendao/Property;

.field public static final IsStar:Lorg/greenrobot/greendao/Property;

.field public static final IsStarTime:Lorg/greenrobot/greendao/Property;

.field public static final Isbn:Lorg/greenrobot/greendao/Property;

.field public static final Keyword:Lorg/greenrobot/greendao/Property;

.field public static final Lang:Lorg/greenrobot/greendao/Property;

.field public static final Pages:Lorg/greenrobot/greendao/Property;

.field public static final ParentPath:Lorg/greenrobot/greendao/Property;

.field public static final Path:Lorg/greenrobot/greendao/Property;

.field public static final PathTxt:Lorg/greenrobot/greendao/Property;

.field public static final Publisher:Lorg/greenrobot/greendao/Property;

.field public static final ReadCount:Lorg/greenrobot/greendao/Property;

.field public static final SIndex:Lorg/greenrobot/greendao/Property;

.field public static final Sequence:Lorg/greenrobot/greendao/Property;

.field public static final Size:Lorg/greenrobot/greendao/Property;

.field public static final SizeTxt:Lorg/greenrobot/greendao/Property;

.field public static final State:Lorg/greenrobot/greendao/Property;

.field public static final Tag:Lorg/greenrobot/greendao/Property;

.field public static final Title:Lorg/greenrobot/greendao/Property;

.field public static final Year:Lorg/greenrobot/greendao/Property;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 25
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/String;

    const/4 v4, 0x1

    const-string v5, "PATH"

    const/4 v1, 0x0

    const-string v3, "path"

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->Path:Lorg/greenrobot/greendao/Property;

    .line 26
    new-instance v1, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "TITLE"

    const/4 v2, 0x1

    const-string v4, "title"

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Title:Lorg/greenrobot/greendao/Property;

    .line 27
    new-instance v2, Lorg/greenrobot/greendao/Property;

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "AUTHOR"

    const/4 v3, 0x2

    const-string v5, "author"

    invoke-direct/range {v2 .. v7}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->Author:Lorg/greenrobot/greendao/Property;

    .line 28
    new-instance v3, Lorg/greenrobot/greendao/Property;

    const-class v5, Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "SEQUENCE"

    const/4 v4, 0x3

    const-string v6, "sequence"

    invoke-direct/range {v3 .. v8}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->Sequence:Lorg/greenrobot/greendao/Property;

    .line 29
    new-instance v4, Lorg/greenrobot/greendao/Property;

    const-class v6, Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "GENRE"

    const/4 v5, 0x4

    const-string v7, "genre"

    invoke-direct/range {v4 .. v9}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->Genre:Lorg/greenrobot/greendao/Property;

    .line 30
    new-instance v5, Lorg/greenrobot/greendao/Property;

    const-class v7, Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "CHILD"

    const/4 v6, 0x5

    const-string v8, "child"

    invoke-direct/range {v5 .. v10}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->Child:Lorg/greenrobot/greendao/Property;

    .line 31
    new-instance v6, Lorg/greenrobot/greendao/Property;

    const-class v8, Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, "ANNOTATION"

    const/4 v7, 0x6

    const-string v9, "annotation"

    invoke-direct/range {v6 .. v11}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->Annotation:Lorg/greenrobot/greendao/Property;

    .line 32
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/Integer;

    const/4 v4, 0x0

    const-string v5, "S_INDEX"

    const/4 v1, 0x7

    const-string v3, "sIndex"

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->SIndex:Lorg/greenrobot/greendao/Property;

    .line 33
    new-instance v1, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/Integer;

    const/4 v5, 0x0

    const-string v6, "CUS_TYPE"

    const/16 v2, 0x8

    const-string v4, "cusType"

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->CusType:Lorg/greenrobot/greendao/Property;

    .line 34
    new-instance v2, Lorg/greenrobot/greendao/Property;

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "EXT"

    const/16 v3, 0x9

    const-string v5, "ext"

    invoke-direct/range {v2 .. v7}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->Ext:Lorg/greenrobot/greendao/Property;

    .line 35
    new-instance v3, Lorg/greenrobot/greendao/Property;

    const-class v5, Ljava/lang/Long;

    const/4 v7, 0x0

    const-string v8, "SIZE"

    const/16 v4, 0xa

    const-string v6, "size"

    invoke-direct/range {v3 .. v8}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->Size:Lorg/greenrobot/greendao/Property;

    .line 36
    new-instance v4, Lorg/greenrobot/greendao/Property;

    const-class v6, Ljava/lang/Long;

    const/4 v8, 0x0

    const-string v9, "DATE"

    const/16 v5, 0xb

    const-string v7, "date"

    invoke-direct/range {v4 .. v9}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->Date:Lorg/greenrobot/greendao/Property;

    .line 37
    new-instance v5, Lorg/greenrobot/greendao/Property;

    const-class v7, Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "DATE_TXT"

    const/16 v6, 0xc

    const-string v8, "dateTxt"

    invoke-direct/range {v5 .. v10}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->DateTxt:Lorg/greenrobot/greendao/Property;

    .line 38
    new-instance v6, Lorg/greenrobot/greendao/Property;

    const-class v8, Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, "SIZE_TXT"

    const/16 v7, 0xd

    const-string v9, "sizeTxt"

    invoke-direct/range {v6 .. v11}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->SizeTxt:Lorg/greenrobot/greendao/Property;

    .line 39
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "PATH_TXT"

    const/16 v1, 0xe

    const-string v3, "pathTxt"

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->PathTxt:Lorg/greenrobot/greendao/Property;

    .line 40
    new-instance v1, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/Boolean;

    const/4 v5, 0x0

    const-string v6, "IS_STAR"

    const/16 v2, 0xf

    const-string v4, "isStar"

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStar:Lorg/greenrobot/greendao/Property;

    .line 41
    new-instance v2, Lorg/greenrobot/greendao/Property;

    const-class v4, Ljava/lang/Long;

    const/4 v6, 0x0

    const-string v7, "IS_STAR_TIME"

    const/16 v3, 0x10

    const-string v5, "isStarTime"

    invoke-direct/range {v2 .. v7}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsStarTime:Lorg/greenrobot/greendao/Property;

    .line 42
    new-instance v3, Lorg/greenrobot/greendao/Property;

    const-class v5, Ljava/lang/Boolean;

    const/4 v7, 0x0

    const-string v8, "IS_RECENT"

    const/16 v4, 0x11

    const-string v6, "isRecent"

    invoke-direct/range {v3 .. v8}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecent:Lorg/greenrobot/greendao/Property;

    .line 43
    new-instance v4, Lorg/greenrobot/greendao/Property;

    const-class v6, Ljava/lang/Long;

    const/4 v8, 0x0

    const-string v9, "IS_RECENT_TIME"

    const/16 v5, 0x12

    const-string v7, "isRecentTime"

    invoke-direct/range {v4 .. v9}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentTime:Lorg/greenrobot/greendao/Property;

    .line 44
    new-instance v5, Lorg/greenrobot/greendao/Property;

    const-class v7, Ljava/lang/Float;

    const/4 v9, 0x0

    const-string v10, "IS_RECENT_PROGRESS"

    const/16 v6, 0x13

    const-string v8, "isRecentProgress"

    invoke-direct/range {v5 .. v10}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsRecentProgress:Lorg/greenrobot/greendao/Property;

    .line 45
    new-instance v6, Lorg/greenrobot/greendao/Property;

    const-class v8, Ljava/lang/Boolean;

    const/4 v10, 0x0

    const-string v11, "IS_SEARCH_BOOK"

    const/16 v7, 0x14

    const-string v9, "isSearchBook"

    invoke-direct/range {v6 .. v11}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->IsSearchBook:Lorg/greenrobot/greendao/Property;

    .line 46
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "LANG"

    const/16 v1, 0x15

    const-string v3, "lang"

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->Lang:Lorg/greenrobot/greendao/Property;

    .line 47
    new-instance v1, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "TAG"

    const/16 v2, 0x16

    const-string v4, "tag"

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->Tag:Lorg/greenrobot/greendao/Property;

    .line 48
    new-instance v2, Lorg/greenrobot/greendao/Property;

    const-class v4, Ljava/lang/Integer;

    const/4 v6, 0x0

    const-string v7, "PAGES"

    const/16 v3, 0x17

    const-string v5, "pages"

    invoke-direct/range {v2 .. v7}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->Pages:Lorg/greenrobot/greendao/Property;

    .line 49
    new-instance v3, Lorg/greenrobot/greendao/Property;

    const-class v5, Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "KEYWORD"

    const/16 v4, 0x18

    const-string v6, "keyword"

    invoke-direct/range {v3 .. v8}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->Keyword:Lorg/greenrobot/greendao/Property;

    .line 50
    new-instance v4, Lorg/greenrobot/greendao/Property;

    const-class v6, Ljava/lang/Integer;

    const/4 v8, 0x0

    const-string v9, "YEAR"

    const/16 v5, 0x19

    const-string/jumbo v7, "year"

    invoke-direct/range {v4 .. v9}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v4, Lcom/foobnix/dao2/FileMetaDao$Properties;->Year:Lorg/greenrobot/greendao/Property;

    .line 51
    new-instance v5, Lorg/greenrobot/greendao/Property;

    const-class v7, Ljava/lang/Integer;

    const/4 v9, 0x0

    const-string v10, "STATE"

    const/16 v6, 0x1a

    const-string v8, "state"

    invoke-direct/range {v5 .. v10}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v5, Lcom/foobnix/dao2/FileMetaDao$Properties;->State:Lorg/greenrobot/greendao/Property;

    .line 52
    new-instance v6, Lorg/greenrobot/greendao/Property;

    const-class v8, Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, "PUBLISHER"

    const/16 v7, 0x1b

    const-string v9, "publisher"

    invoke-direct/range {v6 .. v11}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/foobnix/dao2/FileMetaDao$Properties;->Publisher:Lorg/greenrobot/greendao/Property;

    .line 53
    new-instance v0, Lorg/greenrobot/greendao/Property;

    const-class v2, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "ISBN"

    const/16 v1, 0x1c

    const-string v3, "isbn"

    invoke-direct/range {v0 .. v5}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/foobnix/dao2/FileMetaDao$Properties;->Isbn:Lorg/greenrobot/greendao/Property;

    .line 54
    new-instance v1, Lorg/greenrobot/greendao/Property;

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "PARENT_PATH"

    const/16 v2, 0x1d

    const-string v4, "parentPath"

    invoke-direct/range {v1 .. v6}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v1, Lcom/foobnix/dao2/FileMetaDao$Properties;->ParentPath:Lorg/greenrobot/greendao/Property;

    .line 55
    new-instance v2, Lorg/greenrobot/greendao/Property;

    const-class v4, Ljava/lang/Integer;

    const/4 v6, 0x0

    const-string v7, "FILES_COUNT"

    const/16 v3, 0x1e

    const-string v5, "filesCount"

    invoke-direct/range {v2 .. v7}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v2, Lcom/foobnix/dao2/FileMetaDao$Properties;->FilesCount:Lorg/greenrobot/greendao/Property;

    .line 56
    new-instance v3, Lorg/greenrobot/greendao/Property;

    const-class v5, Ljava/lang/Integer;

    const/4 v7, 0x0

    const-string v8, "READ_COUNT"

    const/16 v4, 0x1f

    const-string v6, "readCount"

    invoke-direct/range {v3 .. v8}, Lorg/greenrobot/greendao/Property;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v3, Lcom/foobnix/dao2/FileMetaDao$Properties;->ReadCount:Lorg/greenrobot/greendao/Property;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
