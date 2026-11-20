.class public Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;
.super Ljava/lang/Object;
.source "DocumentReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/DocumentReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PartPaths"
.end annotation


# instance fields
.field private final comments:Ljava/lang/String;

.field private final endnotes:Ljava/lang/String;

.field private final footnotes:Ljava/lang/String;

.field private final mainDocument:Ljava/lang/String;

.field private final numbering:Ljava/lang/String;

.field private final styles:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->mainDocument:Ljava/lang/String;

    .line 88
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->comments:Ljava/lang/String;

    .line 89
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->endnotes:Ljava/lang/String;

    .line 90
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->footnotes:Ljava/lang/String;

    .line 91
    iput-object p5, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->numbering:Ljava/lang/String;

    .line 92
    iput-object p6, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->styles:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getComments()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->comments:Ljava/lang/String;

    return-object v0
.end method

.method public getEndnotes()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->endnotes:Ljava/lang/String;

    return-object v0
.end method

.method public getFootnotes()Ljava/lang/String;
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->footnotes:Ljava/lang/String;

    return-object v0
.end method

.method public getMainDocument()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->mainDocument:Ljava/lang/String;

    return-object v0
.end method

.method public getNumbering()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->numbering:Ljava/lang/String;

    return-object v0
.end method

.method public getStyles()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->styles:Ljava/lang/String;

    return-object v0
.end method
