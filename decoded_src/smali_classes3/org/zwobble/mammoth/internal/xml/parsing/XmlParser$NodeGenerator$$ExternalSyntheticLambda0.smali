.class public final synthetic Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->lambda$readName$1(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
