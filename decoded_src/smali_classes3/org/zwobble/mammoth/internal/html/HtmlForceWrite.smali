.class public Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;
.super Ljava/lang/Object;
.source "HtmlForceWrite.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/html/HtmlNode;


# static fields
.field public static final FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 4
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;-><init>()V

    sput-object v0, Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 16
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;->visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;)V
    .locals 0

    .line 11
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;->visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)V

    return-void
.end method
