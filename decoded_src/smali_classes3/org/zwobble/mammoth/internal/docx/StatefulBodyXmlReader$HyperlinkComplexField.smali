.class Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;
.super Ljava/lang/Object;
.source "StatefulBodyXmlReader.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HyperlinkComplexField"
.end annotation


# instance fields
.field private final childrenToHyperlink:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;",
            ">;)V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;->childrenToHyperlink:Ljava/util/function/Function;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/function/Function;Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$1;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;-><init>(Ljava/util/function/Function;)V

    return-void
.end method

.method static synthetic access$500(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;)Ljava/util/function/Function;
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;->childrenToHyperlink:Ljava/util/function/Function;

    return-object p0
.end method
