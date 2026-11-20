.class Lcom/foobnix/ext/RtfExtract$3;
.super Lcom/rtfparserkit/parser/RtfListenerAdaptor;
.source "RtfExtract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ext/RtfExtract;->getImageCover(Ljava/lang/String;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field pict:Z

.field final synthetic val$fileInputStream:Ljava/io/BufferedInputStream;

.field final synthetic val$in:Ljava/io/FileInputStream;


# direct methods
.method constructor <init>(Ljava/io/FileInputStream;Ljava/io/BufferedInputStream;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/foobnix/ext/RtfExtract$3;->val$in:Ljava/io/FileInputStream;

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract$3;->val$fileInputStream:Ljava/io/BufferedInputStream;

    invoke-direct {p0}, Lcom/rtfparserkit/parser/RtfListenerAdaptor;-><init>()V

    const/4 p1, 0x0

    .line 244
    iput-boolean p1, p0, Lcom/foobnix/ext/RtfExtract$3;->pict:Z

    return-void
.end method


# virtual methods
.method public processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    .locals 0

    .line 261
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->pngblip:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_1

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->jpegblip:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 262
    iput-boolean p1, p0, Lcom/foobnix/ext/RtfExtract$3;->pict:Z

    return-void
.end method

.method public processString(Ljava/lang/String;)V
    .locals 1

    .line 248
    sget-object v0, Lcom/foobnix/ext/RtfExtract;->decode:[B

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/foobnix/ext/RtfExtract$3;->pict:Z

    if-eqz v0, :cond_0

    .line 249
    invoke-static {p1}, Lcom/rtfparserkit/utils/HexUtils;->parseHexString(Ljava/lang/String;)[B

    move-result-object p1

    sput-object p1, Lcom/foobnix/ext/RtfExtract;->decode:[B

    .line 251
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$3;->val$in:Ljava/io/FileInputStream;

    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    .line 252
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$3;->val$fileInputStream:Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 254
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
