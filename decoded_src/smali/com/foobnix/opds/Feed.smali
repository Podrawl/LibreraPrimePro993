.class public Lcom/foobnix/opds/Feed;
.super Ljava/lang/Object;
.source "Feed.java"


# instance fields
.field public entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation
.end field

.field public homeUrl:Ljava/lang/String;

.field public icon:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public isNeedLoginPassword:Z

.field public links:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Link;",
            ">;"
        }
    .end annotation
.end field

.field public subtitle:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public updated:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/opds/Feed;->links:Ljava/util/List;

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    .line 30
    iput-object p1, p0, Lcom/foobnix/opds/Feed;->homeUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/opds/Feed;->links:Ljava/util/List;

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/foobnix/opds/Feed;->homeUrl:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    return-void
.end method

.method private hasSearchLink()Lcom/foobnix/opds/Link;
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/foobnix/opds/Feed;->links:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/opds/Link;

    .line 43
    invoke-virtual {v1}, Lcom/foobnix/opds/Link;->isSearchLink()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public updateLinksForUI()V
    .locals 5

    .line 35
    invoke-direct {p0}, Lcom/foobnix/opds/Feed;->hasSearchLink()Lcom/foobnix/opds/Link;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 37
    iget-object v1, p0, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    new-instance v2, Lcom/foobnix/opds/Entry;

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/foobnix/opds/Link;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v0, ""

    invoke-direct {v2, v0, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;[Lcom/foobnix/opds/Link;)V

    invoke-interface {v1, v4, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method
