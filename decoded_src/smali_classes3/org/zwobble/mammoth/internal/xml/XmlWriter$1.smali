.class Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;
.super Ljava/lang/Object;
.source "XmlWriter.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeNode(Lorg/zwobble/mammoth/internal/xml/XmlNode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;


# direct methods
.method constructor <init>(Lorg/zwobble/mammoth/internal/xml/XmlWriter;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;->this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Object;
    .locals 1

    .line 58
    :try_start_0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;->this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->access$000(Lorg/zwobble/mammoth/internal/xml/XmlWriter;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 59
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;->this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->access$100(Lorg/zwobble/mammoth/internal/xml/XmlWriter;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 60
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;->this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->access$200(Lorg/zwobble/mammoth/internal/xml/XmlWriter;Ljava/util/List;)V

    .line 61
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;->this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->access$300(Lorg/zwobble/mammoth/internal/xml/XmlWriter;)Ljavax/xml/stream/XMLStreamWriter;

    move-result-object p1

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEndElement()V
    :try_end_0
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception p1

    .line 63
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public visit(Lorg/zwobble/mammoth/internal/xml/XmlTextNode;)Ljava/lang/Object;
    .locals 1

    .line 71
    :try_start_0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;->this$0:Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->access$300(Lorg/zwobble/mammoth/internal/xml/XmlWriter;)Ljavax/xml/stream/XMLStreamWriter;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeCharacters(Ljava/lang/String;)V
    :try_end_0
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception p1

    .line 73
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
