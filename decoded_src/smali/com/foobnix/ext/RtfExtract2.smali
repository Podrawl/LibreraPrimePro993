.class public Lcom/foobnix/ext/RtfExtract2;
.super Ljava/lang/Object;
.source "RtfExtract2.java"


# static fields
.field public static final OUT_FB2_XML:Ljava/lang/String; = "rtf.html"

.field static decode:[B


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extract(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    new-instance v0, Ljava/io/File;

    const-string v1, "rtf.html"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 31
    new-instance p0, Ljava/io/PrintWriter;

    invoke-direct {p0, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/File;)V

    .line 33
    const-string v2, "<!DOCTYPE html>"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 34
    const-string v2, "<html>"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 36
    const-string v2, "<body>"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 39
    new-instance v2, Lcom/rtfparserkit/parser/RtfStreamSource;

    invoke-direct {v2, v1}, Lcom/rtfparserkit/parser/RtfStreamSource;-><init>(Ljava/io/InputStream;)V

    .line 40
    new-instance v3, Lcom/rtfparserkit/parser/standard/StandardRtfParser;

    invoke-direct {v3}, Lcom/rtfparserkit/parser/standard/StandardRtfParser;-><init>()V

    .line 42
    new-instance v4, Lcom/foobnix/ext/RtfExtract2$1;

    invoke-direct {v4, p0, p1}, Lcom/foobnix/ext/RtfExtract2$1;-><init>(Ljava/io/PrintWriter;Ljava/lang/String;)V

    invoke-interface {v3, v2, v4}, Lcom/rtfparserkit/parser/IRtfParser;->parse(Lcom/rtfparserkit/parser/IRtfSource;Lcom/rtfparserkit/parser/IRtfListener;)V

    .line 159
    const-string p1, "</body></html>"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 161
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 162
    invoke-virtual {p0}, Ljava/io/PrintWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 165
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 167
    :goto_0
    new-instance p0, Lcom/foobnix/ext/FooterNote;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/foobnix/ext/FooterNote;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p0
.end method

.method public static getImageCover(Ljava/lang/String;)[B
    .locals 2

    .line 173
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 176
    :try_start_0
    new-instance v0, Lcom/rtfparserkit/parser/RtfStreamSource;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/rtfparserkit/parser/RtfStreamSource;-><init>(Ljava/io/InputStream;)V

    .line 177
    new-instance p0, Lcom/rtfparserkit/parser/standard/StandardRtfParser;

    invoke-direct {p0}, Lcom/rtfparserkit/parser/standard/StandardRtfParser;-><init>()V

    const/4 v1, 0x0

    .line 179
    sput-object v1, Lcom/foobnix/ext/RtfExtract2;->decode:[B

    .line 181
    new-instance v1, Lcom/foobnix/ext/RtfExtract2$2;

    invoke-direct {v1}, Lcom/foobnix/ext/RtfExtract2$2;-><init>()V

    invoke-interface {p0, v0, v1}, Lcom/rtfparserkit/parser/IRtfParser;->parse(Lcom/rtfparserkit/parser/IRtfSource;Lcom/rtfparserkit/parser/IRtfListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 200
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 203
    :goto_0
    sget-object p0, Lcom/foobnix/ext/RtfExtract2;->decode:[B

    return-object p0
.end method
