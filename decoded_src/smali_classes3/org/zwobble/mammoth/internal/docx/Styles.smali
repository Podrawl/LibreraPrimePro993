.class public Lorg/zwobble/mammoth/internal/docx/Styles;
.super Ljava/lang/Object;
.source "Styles.java"


# static fields
.field public static final EMPTY:Lorg/zwobble/mammoth/internal/docx/Styles;


# instance fields
.field private final characterStyles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation
.end field

.field private final numberingStyles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/NumberingStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final paragraphStyles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation
.end field

.field private final tableStyles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 13
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Styles;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v2

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v3

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/zwobble/mammoth/internal/docx/Styles;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/Styles;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Styles;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/NumberingStyle;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->paragraphStyles:Ljava/util/Map;

    .line 27
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->characterStyles:Ljava/util/Map;

    .line 28
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->tableStyles:Ljava/util/Map;

    .line 29
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->numberingStyles:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public findCharacterStyleById(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->characterStyles:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public findNumberingStyleById(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingStyle;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->numberingStyles:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public findParagraphStyleById(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->paragraphStyles:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public findTableStyleById(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Styles;->tableStyles:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
