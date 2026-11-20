.class public Lorg/zwobble/mammoth/internal/styles/BreakMatcher;
.super Ljava/lang/Object;
.source "BreakMatcher.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher<",
        "Lorg/zwobble/mammoth/internal/documents/Break;",
        ">;"
    }
.end annotation


# static fields
.field public static final COLUMN_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

.field public static final LINE_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

.field public static final PAGE_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;


# instance fields
.field private final breakType:Lorg/zwobble/mammoth/internal/documents/Break$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 6
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->LINE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;-><init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->LINE_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    .line 7
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->PAGE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;-><init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->PAGE_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    .line 8
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->COLUMN:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;-><init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->COLUMN_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    return-void
.end method

.method private constructor <init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->breakType:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    return-void
.end method


# virtual methods
.method public bridge synthetic matches(Ljava/lang/Object;)Z
    .locals 0

    .line 5
    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Break;

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->matches(Lorg/zwobble/mammoth/internal/documents/Break;)Z

    move-result p1

    return p1
.end method

.method public matches(Lorg/zwobble/mammoth/internal/documents/Break;)Z
    .locals 1

    .line 18
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Break;->getType()Lorg/zwobble/mammoth/internal/documents/Break$Type;

    move-result-object p1

    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->breakType:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/documents/Break$Type;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
