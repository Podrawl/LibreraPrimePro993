.class public Lat/stefl/opendocument/java/css/StyleSheetParser;
.super Ljava/lang/Object;
.source "StyleSheetParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private parseDefinition(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleDefinition;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    new-instance v0, Lat/stefl/opendocument/java/css/StyleDefinition;

    invoke-direct {v0}, Lat/stefl/opendocument/java/css/StyleDefinition;-><init>()V

    .line 47
    new-instance v1, Lat/stefl/commons/io/UntilCharacterReader;

    const/4 v2, 0x1

    new-array v2, v2, [C

    const/16 v3, 0x7d

    const/4 v4, 0x0

    aput-char v3, v2, v4

    invoke-direct {v1, p1, v2}, Lat/stefl/commons/io/UntilCharacterReader;-><init>(Ljava/io/Reader;[C)V

    .line 50
    :goto_0
    invoke-direct {p0, v1}, Lat/stefl/opendocument/java/css/StyleSheetParser;->parseProperty(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleProperty;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    .line 52
    :cond_0
    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/css/StyleDefinition;->addProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V

    goto :goto_0
.end method

.method private parseProperty(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleProperty;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-static {p1}, Lat/stefl/commons/io/CharStreamUtil;->flushWhitespace(Ljava/io/Reader;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 62
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    .line 63
    invoke-static {p1, v1}, Lat/stefl/commons/io/CharStreamUtil;->readUntilChar(Ljava/io/Reader;C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lat/stefl/commons/util/string/StringUtil;->trimRight(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-static {p1}, Lat/stefl/commons/io/CharStreamUtil;->flushWhitespace(Ljava/io/Reader;)I

    move-result v1

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char v1, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x3b

    .line 68
    invoke-static {p1, v2}, Lat/stefl/commons/io/CharStreamUtil;->readUntilChar(Ljava/io/Reader;C)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lat/stefl/commons/util/string/StringUtil;->trimRight(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 70
    new-instance v1, Lat/stefl/opendocument/java/css/StyleProperty;

    invoke-direct {v1, v0, p1}, Lat/stefl/opendocument/java/css/StyleProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private parseSelector(Ljava/io/Reader;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    invoke-static {p1}, Lat/stefl/commons/io/CharStreamUtil;->flushWhitespace(Ljava/io/Reader;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 40
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7b

    .line 41
    invoke-static {p1, v1}, Lat/stefl/commons/io/CharStreamUtil;->readUntilChar(Ljava/io/Reader;C)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lat/stefl/commons/util/string/StringUtil;->trimRight(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public parse(Ljava/io/File;)Lat/stefl/opendocument/java/css/StyleSheet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/css/StyleSheetParser;->parse(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleSheet;

    move-result-object p1

    return-object p1
.end method

.method public parse(Ljava/io/InputStream;)Lat/stefl/opendocument/java/css/StyleSheet;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/css/StyleSheetParser;->parse(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleSheet;

    move-result-object p1

    return-object p1
.end method

.method public parse(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleSheet;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    new-instance v0, Lat/stefl/opendocument/java/css/StyleSheet;

    invoke-direct {v0}, Lat/stefl/opendocument/java/css/StyleSheet;-><init>()V

    .line 29
    :goto_0
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/css/StyleSheetParser;->parseSelector(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 32
    :cond_0
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/css/StyleSheetParser;->parseDefinition(Ljava/io/Reader;)Lat/stefl/opendocument/java/css/StyleDefinition;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lat/stefl/opendocument/java/css/StyleSheet;->addDefinition(Ljava/lang/String;Lat/stefl/opendocument/java/css/StyleDefinition;)V

    goto :goto_0
.end method
