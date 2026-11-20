.class public Lcom/foobnix/ext/RtfExtract;
.super Ljava/lang/Object;
.source "RtfExtract.java"


# static fields
.field private static final WMF:Ljava/lang/String; = "wmf"

.field static decode:[B


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extract(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 44
    :try_start_0
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/File;)V

    .line 46
    const-string v3, "<!DOCTYPE html>"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 47
    const-string v3, "<html>"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 49
    const-string v3, "<body>"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 51
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 52
    new-instance p0, Lcom/rtfparserkit/parser/RtfStreamSource;

    invoke-direct {p0, v3}, Lcom/rtfparserkit/parser/RtfStreamSource;-><init>(Ljava/io/InputStream;)V

    .line 53
    new-instance v3, Lcom/foobnix/ext/RtfExtract$1;

    invoke-direct {v3}, Lcom/foobnix/ext/RtfExtract$1;-><init>()V

    .line 64
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    if-eqz v4, :cond_1

    .line 66
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v5}, Lcom/foobnix/hypen/HypenUtils;->applyLanguage(Ljava/lang/String;)V

    .line 69
    :cond_1
    invoke-static {}, Lcom/foobnix/hypen/HypenUtils;->resetTokenizer()V

    .line 71
    new-instance v5, Lcom/foobnix/ext/RtfExtract$2;

    invoke-direct {v5, v4, v2, p2, p1}, Lcom/foobnix/ext/RtfExtract$2;-><init>(ZLjava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, p0, v5}, Lcom/rtfparserkit/parser/IRtfParser;->parse(Lcom/rtfparserkit/parser/IRtfSource;Lcom/rtfparserkit/parser/IRtfListener;)V

    .line 221
    const-string p0, "</body></html>"

    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 226
    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 228
    :goto_1
    new-instance p0, Lcom/foobnix/ext/FooterNote;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ext/FooterNote;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-object p0
.end method

.method public static getImageCover(Ljava/lang/String;)[B
    .locals 4

    .line 236
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 237
    new-instance p0, Ljava/io/BufferedInputStream;

    invoke-direct {p0, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 238
    new-instance v1, Lcom/rtfparserkit/parser/RtfStreamSource;

    invoke-direct {v1, p0}, Lcom/rtfparserkit/parser/RtfStreamSource;-><init>(Ljava/io/InputStream;)V

    .line 239
    new-instance v2, Lcom/rtfparserkit/parser/standard/StandardRtfParser;

    invoke-direct {v2}, Lcom/rtfparserkit/parser/standard/StandardRtfParser;-><init>()V

    const/4 v3, 0x0

    .line 241
    sput-object v3, Lcom/foobnix/ext/RtfExtract;->decode:[B

    .line 243
    new-instance v3, Lcom/foobnix/ext/RtfExtract$3;

    invoke-direct {v3, v0, p0}, Lcom/foobnix/ext/RtfExtract$3;-><init>(Ljava/io/FileInputStream;Ljava/io/BufferedInputStream;)V

    invoke-interface {v2, v1, v3}, Lcom/rtfparserkit/parser/IRtfParser;->parse(Lcom/rtfparserkit/parser/IRtfSource;Lcom/rtfparserkit/parser/IRtfListener;)V

    .line 267
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 268
    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 270
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->w(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 274
    :goto_0
    sget-object p0, Lcom/foobnix/ext/RtfExtract;->decode:[B

    return-object p0
.end method
