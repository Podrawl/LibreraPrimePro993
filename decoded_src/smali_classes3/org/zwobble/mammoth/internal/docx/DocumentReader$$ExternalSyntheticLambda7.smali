.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Ljava/io/InputStream;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/OfficeXml;->parseXml(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p1

    return-object p1
.end method
