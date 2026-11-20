.class public Lcom/foobnix/opds/Entry;
.super Ljava/lang/Object;
.source "Entry.java"


# static fields
.field public static final MY_CATALOG:Ljava/lang/String; = ";my-catalog"


# instance fields
.field public appState:Ljava/lang/String;

.field public author:Ljava/lang/String;

.field public authorUrl:Ljava/lang/String;

.field public category:Ljava/lang/String;

.field public content:Ljava/lang/String;

.field public homeUrl:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public links:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Link;",
            ">;"
        }
    .end annotation
.end field

.field public logo:Ljava/lang/String;

.field public summary:Ljava/lang/String;

.field public tempLogo:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public updated:Ljava/lang/String;

.field public year:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->summary:Ljava/lang/String;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 33
    invoke-direct/range {v0 .. v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 43
    invoke-direct/range {v0 .. v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->summary:Ljava/lang/String;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    .line 47
    iput-object p1, p0, Lcom/foobnix/opds/Entry;->homeUrl:Ljava/lang/String;

    if-eqz p5, :cond_0

    .line 49
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/foobnix/opds/Entry;->setAppState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :cond_0
    iput-object p2, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    if-eqz p4, :cond_1

    .line 55
    iput-object p4, p0, Lcom/foobnix/opds/Entry;->tempLogo:Ljava/lang/String;

    .line 56
    new-instance p2, Lcom/foobnix/opds/Link;

    const-string p5, "MY_LOGO"

    invoke-direct {p2, p4, p5}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-object p4, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    invoke-interface {p4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz p3, :cond_2

    .line 60
    iget-object p2, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    new-instance p4, Lcom/foobnix/opds/Link;

    const-string p5, "application/atom+xml;my-catalog"

    invoke-direct {p4, p1, p5, p3}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    :cond_2
    iget-object p2, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    new-instance p3, Lcom/foobnix/opds/Link;

    invoke-direct {p3, p1}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;[Lcom/foobnix/opds/Link;)V
    .locals 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/foobnix/opds/Entry;->summary:Ljava/lang/String;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    .line 73
    iput-object p1, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    .line 74
    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v1, p2, v0

    .line 75
    iget-object v2, p0, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static Home(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Entry;
    .locals 7

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "?from=librera.mobi"

    if-eqz v2, :cond_0

    const-string v2, "&"

    invoke-virtual {v3, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 39
    new-instance v1, Lcom/foobnix/opds/Entry;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v1
.end method


# virtual methods
.method public getTitle()Ljava/lang/String;
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/foobnix/opds/Entry;->author:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/opds/Entry;->author:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setAppState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->fixAppState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->fixAppState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ";"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    .line 69
    iput-object p4, p0, Lcom/foobnix/opds/Entry;->logo:Ljava/lang/String;

    return-void
.end method
