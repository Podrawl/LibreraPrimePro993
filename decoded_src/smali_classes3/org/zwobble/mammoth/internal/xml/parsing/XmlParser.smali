.class public Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;
.super Ljava/lang/Object;
.source "XmlParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;
    }
.end annotation


# instance fields
.field private final namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;->namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    return-void
.end method

.method static synthetic access$000(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;
    .locals 0

    .line 15
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;->namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    return-object p0
.end method


# virtual methods
.method public parseStream(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1

    .line 23
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;-><init>(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;)V

    .line 24
    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax;->parseStream(Ljava/io/InputStream;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V

    .line 25
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->getRoot()Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p1

    return-object p1
.end method

.method public parseString(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1

    .line 29
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;-><init>(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;)V

    .line 30
    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSax;->parseString(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;)V

    .line 31
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->getRoot()Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p1

    return-object p1
.end method
