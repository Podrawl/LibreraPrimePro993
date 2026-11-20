.class public final synthetic Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    check-cast p2, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->lambda$tryCollapse$3(Lorg/zwobble/mammoth/internal/html/HtmlElement;Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
