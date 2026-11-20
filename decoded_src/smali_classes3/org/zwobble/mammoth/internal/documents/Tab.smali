.class public Lorg/zwobble/mammoth/internal/documents/Tab;
.super Ljava/lang/Object;
.source "Tab.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;


# static fields
.field public static final TAB:Lorg/zwobble/mammoth/internal/documents/Tab;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 4
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Tab;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/documents/Tab;-><init>()V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Tab;->TAB:Lorg/zwobble/mammoth/internal/documents/Tab;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 11
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Tab;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
