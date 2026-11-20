.class Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;
.super Ljava/lang/Object;
.source "HtmlWriter.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/html/HtmlWriter;->write(Lorg/zwobble/mammoth/internal/html/HtmlNode;Ljava/lang/StringBuilder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$builder:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 9
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$visit$0(Ljava/lang/StringBuilder;Lorg/zwobble/mammoth/internal/html/HtmlNode;)V
    .locals 0

    .line 21
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->write(Lorg/zwobble/mammoth/internal/html/HtmlNode;Ljava/lang/StringBuilder;)V

    return-void
.end method


# virtual methods
.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)V
    .locals 4

    .line 12
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTagName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getAttributes()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->access$000(Ljava/util/Map;Ljava/lang/StringBuilder;)V

    .line 16
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->isVoid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 17
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    const-string v0, " />"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 19
    :cond_0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getChildren()Ljava/util/List;

    move-result-object v0

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    new-instance v3, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuilder;)V

    invoke-interface {v0, v3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 23
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    const-string v2, "</"

    .line 24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 25
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTagName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 26
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;)V
    .locals 0

    return-void
.end method

.method public visit(Lorg/zwobble/mammoth/internal/html/HtmlTextNode;)V
    .locals 1

    .line 32
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;->val$builder:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlTextNode;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->access$100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
