.class public Lorg/zwobble/mammoth/internal/archives/ZipPaths;
.super Ljava/lang/Object;
.source "ZipPaths.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs joinPath([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 43
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFilter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/List;

    move-result-object p0

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "/"

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 47
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 48
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 50
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 52
    :cond_1
    invoke-static {v2, v0}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$joinPath$0(Ljava/lang/String;)Z
    .locals 0

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static splitPath(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;
    .locals 2

    .line 32
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 34
    new-instance v0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;

    const-string v1, ""

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 36
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    .line 37
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 38
    new-instance v0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
