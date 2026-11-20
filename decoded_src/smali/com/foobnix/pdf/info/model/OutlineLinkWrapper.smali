.class public Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;
.super Ljava/lang/Object;
.source "OutlineLinkWrapper.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final level:I

.field public linkUri:Ljava/lang/String;

.field public targetPage:I

.field public targetUrl:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    .line 20
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->title:Ljava/lang/String;

    .line 21
    iput p3, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    .line 23
    iput-object p4, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->linkUri:Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 26
    const-string p1, "#"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 28
    :try_start_0
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, " "

    const-string p3, ""

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    .line 29
    invoke-static {p1}, Lcom/foobnix/pdf/info/PageUrl;->realToFake(I)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 32
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 33
    iput v0, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    return-void

    .line 35
    :cond_0
    const-string p1, "http:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 36
    iput-object p2, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetUrl:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public static getPageNumber(Ljava/lang/String;)I
    .locals 2

    if-eqz p0, :cond_0

    .line 43
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 45
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 46
    invoke-static {p0}, Lcom/foobnix/pdf/info/PageUrl;->realToFake(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 49
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public getTitleAsString()Ljava/lang/String;
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->title:Ljava/lang/String;

    .line 64
    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 65
    iget-object v2, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->title:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 67
    :cond_0
    const-string/jumbo v1, "~@~"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 68
    const-string v1, "^\\s+"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitleRaw()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->title:Ljava/lang/String;

    return-object v0
.end method
