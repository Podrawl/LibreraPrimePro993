.class interface abstract Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;
.super Ljava/lang/Object;
.source "StatefulBodyXmlReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ComplexField"
.end annotation


# static fields
.field public static final UNKNOWN:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField$1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField$1;-><init>()V

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;->UNKNOWN:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;

    return-void
.end method

.method public static hyperlink(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$ComplexField;"
        }
    .end annotation

    .line 44
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$HyperlinkComplexField;-><init>(Ljava/util/function/Function;Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$1;)V

    return-object v0
.end method
