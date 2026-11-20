.class public Lorg/zwobble/mammoth/internal/xml/XmlElementList;
.super Ljava/lang/Object;
.source "XmlElementList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
        ">;"
    }
.end annotation


# instance fields
.field private final elements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->elements:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$findChildren$0(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Iterable;
    .locals 0

    .line 23
    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;
    .locals 3

    .line 21
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->elements:Ljava/util/List;

    new-instance v2, Lorg/zwobble/mammoth/internal/xml/XmlElementList$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElementList;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
