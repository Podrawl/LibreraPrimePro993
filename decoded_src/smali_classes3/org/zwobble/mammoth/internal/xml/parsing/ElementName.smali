.class Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;
.super Ljava/lang/Object;
.source "ElementName.java"


# instance fields
.field private final localName:Ljava/lang/String;

.field private final uri:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->uri:Ljava/lang/String;

    .line 9
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->localName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getLocalName()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->localName:Ljava/lang/String;

    return-object v0
.end method

.method getUri()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->uri:Ljava/lang/String;

    return-object v0
.end method
