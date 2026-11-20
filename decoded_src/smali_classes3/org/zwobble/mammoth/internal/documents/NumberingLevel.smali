.class public Lorg/zwobble/mammoth/internal/documents/NumberingLevel;
.super Ljava/lang/Object;
.source "NumberingLevel.java"


# instance fields
.field private final isOrdered:Z

.field private final levelIndex:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->levelIndex:Ljava/lang/String;

    .line 17
    iput-boolean p2, p0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->isOrdered:Z

    return-void
.end method

.method public static ordered(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/NumberingLevel;
    .locals 2

    .line 5
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method

.method public static unordered(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/NumberingLevel;
    .locals 2

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method


# virtual methods
.method public getLevelIndex()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->levelIndex:Ljava/lang/String;

    return-object v0
.end method

.method public isOrdered()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->isOrdered:Z

    return v0
.end method
