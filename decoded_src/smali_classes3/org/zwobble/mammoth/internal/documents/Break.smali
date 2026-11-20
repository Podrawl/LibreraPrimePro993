.class public Lorg/zwobble/mammoth/internal/documents/Break;
.super Ljava/lang/Object;
.source "Break.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/documents/Break$Type;
    }
.end annotation


# static fields
.field public static final COLUMN_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

.field public static final LINE_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

.field public static final PAGE_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;


# instance fields
.field private final type:Lorg/zwobble/mammoth/internal/documents/Break$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Break;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->LINE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/documents/Break;-><init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break;->LINE_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

    .line 11
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Break;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->PAGE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/documents/Break;-><init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break;->PAGE_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

    .line 12
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Break;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->COLUMN:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/documents/Break;-><init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break;->COLUMN_BREAK:Lorg/zwobble/mammoth/internal/documents/Break;

    return-void
.end method

.method private constructor <init>(Lorg/zwobble/mammoth/internal/documents/Break$Type;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Break;->type:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    return-void
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor<",
            "TT;TU;>;TU;)TT;"
        }
    .end annotation

    .line 26
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Break;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getType()Lorg/zwobble/mammoth/internal/documents/Break$Type;
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Break;->type:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    return-object v0
.end method
