.class public Lorg/librera/XMLParserConfiguration;
.super Ljava/lang/Object;
.source "XMLParserConfiguration.java"


# static fields
.field public static final KEEP_STRINGS:Lorg/librera/XMLParserConfiguration;

.field public static final ORIGINAL:Lorg/librera/XMLParserConfiguration;


# instance fields
.field public final cDataTagName:Ljava/lang/String;

.field public final convertNilAttributeToNull:Z

.field public final keepStrings:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    new-instance v0, Lorg/librera/XMLParserConfiguration;

    invoke-direct {v0}, Lorg/librera/XMLParserConfiguration;-><init>()V

    sput-object v0, Lorg/librera/XMLParserConfiguration;->ORIGINAL:Lorg/librera/XMLParserConfiguration;

    .line 35
    new-instance v0, Lorg/librera/XMLParserConfiguration;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/librera/XMLParserConfiguration;-><init>(Z)V

    sput-object v0, Lorg/librera/XMLParserConfiguration;->KEEP_STRINGS:Lorg/librera/XMLParserConfiguration;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    .line 57
    const-string v1, "content"

    invoke-direct {p0, v0, v1, v0}, Lorg/librera/XMLParserConfiguration;-><init>(ZLjava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, v0, p1, v0}, Lorg/librera/XMLParserConfiguration;-><init>(ZLjava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2

    .line 66
    const-string v0, "content"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lorg/librera/XMLParserConfiguration;-><init>(ZLjava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-boolean p1, p0, Lorg/librera/XMLParserConfiguration;->keepStrings:Z

    .line 89
    iput-object p2, p0, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 90
    iput-boolean p1, p0, Lorg/librera/XMLParserConfiguration;->convertNilAttributeToNull:Z

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;Z)V
    .locals 0

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-boolean p1, p0, Lorg/librera/XMLParserConfiguration;->keepStrings:Z

    .line 104
    iput-object p2, p0, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 105
    iput-boolean p3, p0, Lorg/librera/XMLParserConfiguration;->convertNilAttributeToNull:Z

    return-void
.end method
