.class public final synthetic Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;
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
    check-cast p1, Lorg/zwobble/mammoth/internal/styles/StyleMapping;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->getHtmlPath()Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p1

    return-object p1
.end method
