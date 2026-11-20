.class public Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;
.super Ljava/lang/Object;
.source "RegexTokeniser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TokenRule"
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
.field private final regex:Ljava/util/regex/Pattern;

.field private final type:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/util/regex/Pattern;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 27
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;->type:Ljava/lang/Object;

    .line 28
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;->regex:Ljava/util/regex/Pattern;

    return-void

    .line 24
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "regex cannot contain any groups"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;)Ljava/lang/Object;
    .locals 0

    .line 18
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;->type:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$100(Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;)Ljava/util/regex/Pattern;
    .locals 0

    .line 18
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;->regex:Ljava/util/regex/Pattern;

    return-object p0
.end method
