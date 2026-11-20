.class public Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;
.super Ljava/lang/Object;
.source "TokenIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator$Action;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final end:Lorg/zwobble/mammoth/internal/styles/parsing/Token;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;"
        }
    .end annotation
.end field

.field private index:I

.field private final tokens:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Lorg/zwobble/mammoth/internal/styles/parsing/Token;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;>;",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->tokens:Ljava/util/List;

    .line 14
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->end:Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    const/4 p1, 0x0

    .line 15
    iput p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    return-void
.end method

.method private getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->tokens:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 103
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->tokens:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    return-object p1

    .line 105
    :cond_0
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->end:Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    return-object p1
.end method

.method private unexpectedTokenType(Ljava/lang/Object;Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;)",
            "Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;"
        }
    .end annotation

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected token of type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " but was of type "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getTokenType()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public isNext(ILjava/lang/Object;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 19
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    add-int/2addr v0, p1

    .line 20
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object p1

    .line 21
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getTokenType()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isNext(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p0, v0, p1, p2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->isNext(ILjava/lang/Object;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public next()Lorg/zwobble/mammoth/internal/styles/parsing/Token;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;"
        }
    .end annotation

    .line 42
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    .line 43
    iget v1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    return-object v0
.end method

.method public next(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/styles/parsing/Token;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;"
        }
    .end annotation

    .line 48
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getTokenType()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 50
    iget p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    return-object v0

    .line 53
    :cond_0
    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->unexpectedTokenType(Ljava/lang/Object;Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p1

    throw p1
.end method

.method public nextValue(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 58
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public peekTokenType()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 38
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getTokenType()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public skip()V
    .locals 1

    .line 62
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    return-void
.end method

.method public skip(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 66
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getTokenType()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 70
    iget p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    return-void

    .line 68
    :cond_0
    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->unexpectedTokenType(Ljava/lang/Object;Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p1

    throw p1
.end method

.method public skip(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 74
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->getToken(I)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getTokenType()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 78
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 79
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 82
    iget p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    return-void

    .line 80
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "expected "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " token with value "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but value was "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p1

    throw p1

    .line 76
    :cond_1
    invoke-direct {p0, p1, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->unexpectedTokenType(Ljava/lang/Object;Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p1

    throw p1
.end method

.method public tryParse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator$Action;)Z
    .locals 1

    .line 90
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    .line 92
    :try_start_0
    invoke-interface {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator$Action;->run()V
    :try_end_0
    .catch Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    .line 96
    :catch_0
    iput v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->index:I

    const/4 p1, 0x0

    return p1
.end method

.method public trySkip(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 29
    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->isNext(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 30
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
