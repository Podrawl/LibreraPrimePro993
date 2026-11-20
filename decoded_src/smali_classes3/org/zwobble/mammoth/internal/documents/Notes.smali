.class public Lorg/zwobble/mammoth/internal/documents/Notes;
.super Ljava/lang/Object;
.source "Notes.java"


# static fields
.field public static final EMPTY:Lorg/zwobble/mammoth/internal/documents/Notes;


# instance fields
.field private final notes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/zwobble/mammoth/internal/documents/NoteType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Note;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Notes;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/documents/Notes;-><init>(Ljava/util/List;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Notes;->EMPTY:Lorg/zwobble/mammoth/internal/documents/Notes;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Note;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda2;-><init>()V

    .line 17
    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMultiMapWithKey(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda3;-><init>()V

    .line 16
    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->eagerMapValues(Ljava/util/Map;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Notes;->notes:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$findNote$1(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Optional;
    .locals 0

    .line 23
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$0(Ljava/util/List;)Ljava/util/Map;
    .locals 1

    .line 18
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->toMapWithKey(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public findNote(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/NoteType;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Note;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Notes;->notes:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Lorg/zwobble/mammoth/internal/documents/Notes$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 23
    invoke-virtual {p1, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
