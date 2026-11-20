.class public Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;
.super Ljava/lang/Object;
.source "BodyXmlReader.java"


# instance fields
.field private final contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

.field private final file:Lorg/zwobble/mammoth/internal/archives/Archive;

.field private final fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

.field private final numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

.field private final relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

.field private final styles:Lorg/zwobble/mammoth/internal/docx/Styles;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/docx/Styles;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Relationships;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/FileReader;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    .line 25
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    .line 26
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    .line 27
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    .line 28
    iput-object p5, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->file:Lorg/zwobble/mammoth/internal/archives/Archive;

    .line 29
    iput-object p6, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    return-void
.end method


# virtual methods
.method public readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 7

    .line 44
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    iget-object v5, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->file:Lorg/zwobble/mammoth/internal/archives/Archive;

    iget-object v6, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    invoke-direct/range {v0 .. v6}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Relationships;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/FileReader;)V

    .line 51
    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method

.method readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 33
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->styles:Lorg/zwobble/mammoth/internal/docx/Styles;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->numbering:Lorg/zwobble/mammoth/internal/docx/Numbering;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->relationships:Lorg/zwobble/mammoth/internal/docx/Relationships;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->contentTypes:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    iget-object v5, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->file:Lorg/zwobble/mammoth/internal/archives/Archive;

    iget-object v6, p0, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->fileReader:Lorg/zwobble/mammoth/internal/docx/FileReader;

    invoke-direct/range {v0 .. v6}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Relationships;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/FileReader;)V

    .line 40
    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method
