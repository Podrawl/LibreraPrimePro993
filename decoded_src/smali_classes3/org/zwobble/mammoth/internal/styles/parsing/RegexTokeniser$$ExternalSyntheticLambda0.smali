.class public final synthetic Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/regex/Matcher;


# direct methods
.method public synthetic constructor <init>(Ljava/util/regex/Matcher;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda0;->f$0:Ljava/util/regex/Matcher;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda0;->f$0:Ljava/util/regex/Matcher;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->lambda$tokenise$2(Ljava/util/regex/Matcher;Ljava/lang/Integer;)Z

    move-result p1

    return p1
.end method
