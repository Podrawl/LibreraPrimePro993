.class public Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;
.super Ljava/lang/Object;
.source "DocumentTranslatorUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;
    }
.end annotation


# static fields
.field private static final DEFAULT_CACHE_PREFIX:Ljava/lang/String; = "odf_"

.field private static final DEFAULT_CACHE_SUFFIX:Ljava/lang/String; = ".html"

.field private static final SINGLE_TITLE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const-string v0, ""

    .line 23
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;->SINGLE_TITLE:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static provideOutput(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    const-string v0, "odf_"

    const-string v1, ".html"

    invoke-static {p0, p1, v0, v1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;->provideOutput(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;

    move-result-object p0

    return-object p0
.end method

.method public static provideOutput(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    new-instance v0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;-><init>(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil-IA;)V

    .line 87
    invoke-virtual {p1}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->getCache()Lat/stefl/opendocument/java/util/FileCache;

    move-result-object v1

    .line 89
    invoke-virtual {p1}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->isSplitPages()Z

    move-result p1

    if-eqz p1, :cond_3

    instance-of p1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    instance-of p1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    if-eqz p1, :cond_1

    .line 94
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getAsSpreadsheet()Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->getTableCount()I

    move-result p1

    invoke-static {v0, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;I)V

    .line 95
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getAsSpreadsheet()Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    move-result-object p0

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->getTableNames()Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputtitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V

    goto :goto_1

    .line 96
    :cond_1
    instance-of p1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    if-eqz p1, :cond_2

    .line 97
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getAsPresentation()Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->getPageCount()I

    move-result p1

    invoke-static {v0, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;I)V

    .line 98
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocument;->getAsPresentation()Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    move-result-object p0

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->getPageNames()Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputtitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V

    goto :goto_1

    .line 100
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "unsupported document"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    .line 90
    invoke-static {v0, p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;I)V

    .line 91
    sget-object p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;->SINGLE_TITLE:Ljava/util/List;

    invoke-static {v0, p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputtitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V

    .line 104
    :goto_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputnames(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V

    .line 105
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fgetcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)I

    move-result p0

    new-array p0, p0, [Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const/4 p1, 0x0

    .line 107
    :goto_2
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fgetcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)I

    move-result v2

    if-ge p1, v2, :cond_4

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 109
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fgetnames(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    invoke-interface {v1, v2}, Lat/stefl/opendocument/java/util/FileCache;->create(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 112
    new-instance v3, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;

    new-instance v4, Ljava/io/FileWriter;

    invoke-direct {v4, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;-><init>(Ljava/io/Writer;)V

    aput-object v3, p0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 115
    :cond_4
    invoke-static {v0, v1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputcache(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Lat/stefl/opendocument/java/util/FileCache;)V

    .line 116
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fgetnames(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputnames(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V

    .line 117
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fgettitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputtitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V

    .line 118
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    invoke-direct {p1, p0}, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;-><init>([Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    invoke-static {v0, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fputwriter(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;)V

    return-object v0
.end method

.method public static translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    invoke-static {p0, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;->provideOutput(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;

    move-result-object v0

    .line 126
    invoke-static {p0, p1, v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;->translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)V

    .line 127
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->-$$Nest$fgetwriter(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    move-result-object p0

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->close()V

    return-object v0
.end method

.method public static translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p1}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->isSplitPages()Z

    move-result v0

    const-string v1, "unsupported document"

    if-eqz v0, :cond_3

    instance-of v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    instance-of v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    if-eqz v0, :cond_1

    .line 147
    new-instance v0, Lat/stefl/opendocument/java/translator/document/BulkSpreadsheetTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/BulkSpreadsheetTranslator;-><init>()V

    goto :goto_1

    .line 148
    :cond_1
    instance-of v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    if-eqz v0, :cond_2

    .line 149
    new-instance v0, Lat/stefl/opendocument/java/translator/document/BulkPresentationTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/BulkPresentationTranslator;-><init>()V

    goto :goto_1

    .line 151
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 136
    :cond_3
    :goto_0
    instance-of v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;

    if-eqz v0, :cond_4

    .line 137
    new-instance v0, Lat/stefl/opendocument/java/translator/document/TextTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/TextTranslator;-><init>()V

    goto :goto_1

    .line 138
    :cond_4
    instance-of v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    if-eqz v0, :cond_5

    .line 139
    new-instance v0, Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;-><init>()V

    goto :goto_1

    .line 140
    :cond_5
    instance-of v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    if-eqz v0, :cond_6

    .line 141
    new-instance v0, Lat/stefl/opendocument/java/translator/document/PresentationTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/PresentationTranslator;-><init>()V

    .line 155
    :goto_1
    invoke-virtual {p2}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->getWriter()Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    move-result-object p2

    invoke-virtual {v0, p0, p2, p1}, Lat/stefl/opendocument/java/translator/document/DocumentTranslator;->translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V

    return-void

    .line 143
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
