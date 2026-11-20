.class Lorg/zwobble/mammoth/internal/styles/Ignore;
.super Ljava/lang/Object;
.source "Ignore.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/HtmlPath;


# static fields
.field static final INSTANCE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/Ignore;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/Ignore;-><init>()V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/Ignore;->INSTANCE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$wrap$0()Ljava/util/List;
    .locals 1

    .line 18
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;)",
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;"
        }
    .end annotation

    .line 18
    new-instance p1, Lorg/zwobble/mammoth/internal/styles/Ignore$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/styles/Ignore$$ExternalSyntheticLambda0;-><init>()V

    return-object p1
.end method
