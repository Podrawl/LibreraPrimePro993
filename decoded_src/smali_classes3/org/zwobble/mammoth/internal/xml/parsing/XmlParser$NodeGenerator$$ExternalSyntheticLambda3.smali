.class public final synthetic Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda3;->f$0:Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda3;->f$0:Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->$r8$lambda$WL4PcN7H1P7vKv4IyoLSVOkWwdc(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
