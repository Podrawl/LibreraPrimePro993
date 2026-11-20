.class Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;
.super Ljava/lang/Object;
.source "XmlWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/xml/XmlWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "XmlName"
.end annotation


# instance fields
.field private final localName:Ljava/lang/String;

.field private final namespace:Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;


# direct methods
.method private constructor <init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;Ljava/lang/String;)V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->namespace:Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    .line 136
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->localName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;)V
    .locals 0

    .line 130
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;-><init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;
    .locals 0

    .line 130
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->namespace:Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    return-object p0
.end method

.method static synthetic access$500(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Ljava/lang/String;
    .locals 0

    .line 130
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->localName:Ljava/lang/String;

    return-object p0
.end method
