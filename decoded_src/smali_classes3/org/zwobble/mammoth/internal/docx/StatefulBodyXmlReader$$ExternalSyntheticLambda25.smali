.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;->f$0:Ljava/util/Set;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;->f$1:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;->f$0:Ljava/util/Set;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda25;->f$1:Ljava/util/Map;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    invoke-static {v0, v1, p1, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->lambda$calculateRowspans$10(Ljava/util/Set;Ljava/util/Map;Ljava/lang/Integer;Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    move-result-object p1

    return-object p1
.end method
