.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StylesXml$$ExternalSyntheticLambda1;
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
    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/StylesXml;->$r8$lambda$dmzz2OSRTCAai2gz7Y6BugjR7-k(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method
