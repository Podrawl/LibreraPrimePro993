.class public final enum Lcom/foobnix/pdf/info/wrapper/UITab;
.super Ljava/lang/Enum;
.source "UITab.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/foobnix/pdf/info/wrapper/UITab;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum BookmarksFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum GoogleDrive2Fragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum OpdsFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum PrefFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum RecentFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

.field public static final enum StarsFragment:Lcom/foobnix/pdf/info/wrapper/UITab;


# instance fields
.field private clazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/foobnix/ui2/fragment/UIFragment;",
            ">;"
        }
    .end annotation
.end field

.field private icon:I

.field public index:I

.field private isVisible:Z

.field private name:I


# direct methods
.method private static synthetic $values()[Lcom/foobnix/pdf/info/wrapper/UITab;
    .locals 8

    .line 19
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v1, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v2, Lcom/foobnix/pdf/info/wrapper/UITab;->RecentFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->StarsFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v4, Lcom/foobnix/pdf/info/wrapper/UITab;->BookmarksFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v5, Lcom/foobnix/pdf/info/wrapper/UITab;->OpdsFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v6, Lcom/foobnix/pdf/info/wrapper/UITab;->PrefFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v7, Lcom/foobnix/pdf/info/wrapper/UITab;->GoogleDrive2Fragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    filled-new-array/range {v0 .. v7}, [Lcom/foobnix/pdf/info/wrapper/UITab;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 21
    new-instance v0, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v1, Lcom/foobnix/ui2/fragment/SearchFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v1, v1, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget-object v1, Lcom/foobnix/ui2/fragment/SearchFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v1, v1, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const-class v6, Lcom/foobnix/ui2/fragment/SearchFragment2;

    const/4 v7, 0x1

    const-string v1, "SearchFragment"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 22
    new-instance v1, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sget-object v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const-class v7, Lcom/foobnix/ui2/fragment/BrowseFragment2;

    const/4 v8, 0x1

    const-string v2, "BrowseFragment"

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v8}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v1, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 23
    new-instance v2, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/RecentFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    sget-object v0, Lcom/foobnix/ui2/fragment/RecentFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const-class v8, Lcom/foobnix/ui2/fragment/RecentFragment2;

    const/4 v9, 0x1

    const-string v3, "RecentFragment"

    const/4 v4, 0x2

    const/4 v5, 0x2

    invoke-direct/range {v2 .. v9}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v2, Lcom/foobnix/pdf/info/wrapper/UITab;->RecentFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 24
    new-instance v3, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sget-object v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const-class v9, Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    const/4 v10, 0x1

    const-string v4, "StarsFragment"

    const/4 v5, 0x3

    const/4 v6, 0x3

    invoke-direct/range {v3 .. v10}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->StarsFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 25
    new-instance v4, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    sget-object v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const-class v10, Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    const/4 v11, 0x1

    const-string v5, "BookmarksFragment"

    const/4 v6, 0x4

    const/4 v7, 0x4

    invoke-direct/range {v4 .. v11}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v4, Lcom/foobnix/pdf/info/wrapper/UITab;->BookmarksFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 26
    new-instance v5, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    sget-object v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const-class v11, Lcom/foobnix/ui2/fragment/OpdsFragment2;

    const/4 v12, 0x1

    const-string v6, "OpdsFragment"

    const/4 v7, 0x5

    const/4 v8, 0x5

    invoke-direct/range {v5 .. v12}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v5, Lcom/foobnix/pdf/info/wrapper/UITab;->OpdsFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 27
    new-instance v6, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/PrefFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v10

    sget-object v0, Lcom/foobnix/ui2/fragment/PrefFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    const-class v12, Lcom/foobnix/ui2/fragment/PrefFragment2;

    const/4 v13, 0x1

    const-string v7, "PrefFragment"

    const/4 v8, 0x6

    const/4 v9, 0x6

    invoke-direct/range {v6 .. v13}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v6, Lcom/foobnix/pdf/info/wrapper/UITab;->PrefFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 29
    new-instance v7, Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    sget-object v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->PAIR:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    const-class v13, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    const/4 v14, 0x1

    const-string v8, "GoogleDrive2Fragment"

    const/4 v9, 0x7

    const/4 v10, 0x7

    invoke-direct/range {v7 .. v14}, Lcom/foobnix/pdf/info/wrapper/UITab;-><init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V

    sput-object v7, Lcom/foobnix/pdf/info/wrapper/UITab;->GoogleDrive2Fragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 19
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->$values()[Lcom/foobnix/pdf/info/wrapper/UITab;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->$VALUES:[Lcom/foobnix/pdf/info/wrapper/UITab;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIILjava/lang/Class;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/Class<",
            "+",
            "Lcom/foobnix/ui2/fragment/UIFragment;",
            ">;Z)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    .line 39
    iput p4, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->name:I

    .line 40
    iput p5, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->icon:I

    .line 41
    iput-object p6, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->clazz:Ljava/lang/Class;

    .line 42
    iput-boolean p7, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible:Z

    return-void
.end method

.method public static getByIndex(I)Lcom/foobnix/pdf/info/wrapper/UITab;
    .locals 5

    .line 62
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->values()[Lcom/foobnix/pdf/info/wrapper/UITab;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 63
    iget v4, v3, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 67
    :cond_1
    sget-object p0, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    return-object p0
.end method

.method public static getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I
    .locals 5

    .line 88
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/UITab;->getOrdered()Ljava/util/List;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v3, v2

    .line 90
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 91
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/pdf/info/wrapper/UITab;

    iget-boolean v4, v4, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible:Z

    if-eqz v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 94
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p0, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static getOrdered()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/wrapper/UITab;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v0

    .line 72
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    .line 73
    const-string v2, "getOrdered"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 74
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 75
    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v1, v5

    .line 76
    const-string v7, "#"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 77
    aget-object v7, v6, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x1

    .line 78
    aget-object v6, v6, v8

    const-string v8, "1"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 79
    invoke-static {v7}, Lcom/foobnix/pdf/info/wrapper/UITab;->getByIndex(I)Lcom/foobnix/pdf/info/wrapper/UITab;

    move-result-object v7

    .line 80
    invoke-virtual {v7, v6}, Lcom/foobnix/pdf/info/wrapper/UITab;->setVisible(Z)V

    .line 81
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 83
    :cond_0
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    .line 84
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isShowCloudsPreferences()Z
    .locals 4

    .line 121
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v0

    .line 122
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->GoogleDrive2Fragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    iget v3, v3, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 123
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isShowLibrary()Z
    .locals 4

    .line 109
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v0

    .line 110
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    iget v3, v3, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 111
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isShowPreferences()Z
    .locals 4

    .line 115
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v0

    .line 116
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->PrefFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    iget v3, v3, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 117
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isShowRecent()Z
    .locals 4

    .line 103
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v0

    .line 104
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->RecentFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    iget v3, v3, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 105
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/foobnix/pdf/info/wrapper/UITab;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 19
    const-class v0, Lcom/foobnix/pdf/info/wrapper/UITab;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/foobnix/pdf/info/wrapper/UITab;

    return-object p0
.end method

.method public static values()[Lcom/foobnix/pdf/info/wrapper/UITab;
    .locals 1

    .line 19
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->$VALUES:[Lcom/foobnix/pdf/info/wrapper/UITab;

    invoke-virtual {v0}, [Lcom/foobnix/pdf/info/wrapper/UITab;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/foobnix/pdf/info/wrapper/UITab;

    return-object v0
.end method


# virtual methods
.method public getClazz()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/foobnix/ui2/fragment/UIFragment;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->clazz:Ljava/lang/Class;

    return-object v0
.end method

.method public getIcon()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->icon:I

    return v0
.end method

.method public getIndex()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    return v0
.end method

.method public getName()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->name:I

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 133
    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->GoogleDrive2Fragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 136
    :cond_0
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible:Z

    return v0
.end method

.method public setVisible(Z)V
    .locals 0

    .line 140
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/wrapper/UITab;->isVisible:Z

    return-void
.end method
