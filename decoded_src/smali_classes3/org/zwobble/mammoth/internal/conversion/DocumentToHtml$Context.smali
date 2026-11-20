.class Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;
.super Ljava/lang/Object;
.source "DocumentToHtml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Context"
.end annotation


# instance fields
.field private final isHeader:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-boolean p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;->isHeader:Z

    return-void
.end method

.method static synthetic access$500(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;->isHeader:Z

    return p0
.end method


# virtual methods
.method isHeader(Z)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;
    .locals 1

    .line 72
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;-><init>(Z)V

    return-object v0
.end method
