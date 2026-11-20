.class public Lcom/foobnix/pdf/info/FileMetaComparators;
.super Ljava/lang/Object;
.source "FileMetaComparators.java"


# static fields
.field public static BR_BY_AUTHOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BR_BY_EXT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BR_BY_NUMBER1:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BR_BY_PAGES:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BR_BY_TITLE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BR_SORT_BY_STAR_TIME:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_DATE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_DATE_SIMPLE_META:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_PATH:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_PATH_FILE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_PATH_NUMBER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_RECENT_TIME:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_SIZE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static BY_SYNC_DATE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static DIRS:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static SIMPLE_META_BY_TIME:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/foobnix/model/SimpleMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static naturalOrderComparator:Lcom/foobnix/pdf/info/NaturalOrderComparator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$1;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$1;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_PATH:Ljava/util/Comparator;

    .line 24
    new-instance v0, Lcom/foobnix/pdf/info/NaturalOrderComparator;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/NaturalOrderComparator;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->naturalOrderComparator:Lcom/foobnix/pdf/info/NaturalOrderComparator;

    .line 25
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$2;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$2;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_PATH_NUMBER:Ljava/util/Comparator;

    .line 35
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$3;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$3;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_PATH_FILE:Ljava/util/Comparator;

    .line 45
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$4;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$4;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE:Ljava/util/Comparator;

    .line 54
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$5;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$5;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE_SIMPLE_META:Ljava/util/Comparator;

    .line 63
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$6;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$6;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_SYNC_DATE:Ljava/util/Comparator;

    .line 73
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$7;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$7;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_RECENT_TIME:Ljava/util/Comparator;

    .line 82
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$8;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$8;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_SIZE:Ljava/util/Comparator;

    .line 92
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$9;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$9;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_EXT:Ljava/util/Comparator;

    .line 102
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$10;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$10;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_NUMBER1:Ljava/util/Comparator;

    .line 110
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$11;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$11;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_PAGES:Ljava/util/Comparator;

    .line 118
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$12;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$12;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_TITLE:Ljava/util/Comparator;

    .line 131
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$13;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$13;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_SORT_BY_STAR_TIME:Ljava/util/Comparator;

    .line 141
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$14;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$14;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_AUTHOR:Ljava/util/Comparator;

    .line 153
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$15;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$15;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->DIRS:Ljava/util/Comparator;

    .line 167
    new-instance v0, Lcom/foobnix/pdf/info/FileMetaComparators$16;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/FileMetaComparators$16;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->SIMPLE_META_BY_TIME:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compareInt(II)I
    .locals 0

    if-ge p0, p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p0, p1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static compareLong(JJ)I
    .locals 0

    cmp-long p0, p0, p2

    if-gez p0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
