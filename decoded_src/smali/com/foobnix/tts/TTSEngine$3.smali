.class Lcom/foobnix/tts/TTSEngine$3;
.super Ljava/lang/Object;
.source "TTSEngine.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnUtteranceCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSEngine;->speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSEngine;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$folder:Ljava/lang/String;

.field final synthetic val$from:I

.field final synthetic val$info:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$page:I

.field final synthetic val$to:I

.field final synthetic val$wav:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSEngine;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 385
    iput-object p1, p0, Lcom/foobnix/tts/TTSEngine$3;->this$0:Lcom/foobnix/tts/TTSEngine;

    iput p2, p0, Lcom/foobnix/tts/TTSEngine$3;->val$page:I

    iput-object p3, p0, Lcom/foobnix/tts/TTSEngine$3;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p4, p0, Lcom/foobnix/tts/TTSEngine$3;->val$wav:Ljava/lang/String;

    iput-object p5, p0, Lcom/foobnix/tts/TTSEngine$3;->val$folder:Ljava/lang/String;

    iput-object p6, p0, Lcom/foobnix/tts/TTSEngine$3;->val$info:Lcom/foobnix/android/utils/ResultResponse;

    iput p7, p0, Lcom/foobnix/tts/TTSEngine$3;->val$from:I

    iput p8, p0, Lcom/foobnix/tts/TTSEngine$3;->val$to:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUtteranceCompleted(Ljava/lang/String;)V
    .locals 10

    .line 388
    iget p1, p0, Lcom/foobnix/tts/TTSEngine$3;->val$page:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine$3;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "speakToFile onUtteranceCompleted"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 390
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isConvertToMp3:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 392
    :try_start_0
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine$3;->val$wav:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 393
    new-instance v0, Lcom/github/axet/lamejni/Lame;

    invoke-direct {v0}, Lcom/github/axet/lamejni/Lame;-><init>()V

    .line 395
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v3, 0x2c

    .line 396
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->mark(I)V

    const/16 v4, 0x18

    const/4 v5, 0x4

    .line 397
    invoke-static {v2, v4, v5}, Lcom/foobnix/mobi/parser/MobiParserIS;->asInt_LITTLE_ENDIAN(Ljava/io/InputStream;II)I

    move-result v4

    .line 398
    const-string v6, "bitrate"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 399
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 400
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 402
    invoke-static {v2}, Lcom/foobnix/mobi/parser/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v6

    .line 404
    array-length v7, v6

    div-int/lit8 v7, v7, 0x2

    new-array v8, v7, [S

    .line 405
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 406
    invoke-virtual {v6, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 407
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v6

    .line 408
    invoke-virtual {v6, v8}, Ljava/nio/ShortBuffer;->get([S)Ljava/nio/ShortBuffer;

    const/16 v6, 0x80

    .line 410
    invoke-virtual {v0, v1, v4, v6, v5}, Lcom/github/axet/lamejni/Lame;->open(IIII)V

    .line 411
    invoke-virtual {v0, v8, v3, v7}, Lcom/github/axet/lamejni/Lame;->encode([SII)[B

    move-result-object v3

    .line 412
    invoke-virtual {v0}, Lcom/github/axet/lamejni/Lame;->close()[B

    .line 413
    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/foobnix/tts/TTSEngine$3;->val$wav:Ljava/lang/String;

    const-string v5, ".wav"

    const-string v6, ".mp3"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 414
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 415
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v4, v0}, Lcom/foobnix/android/utils/IO;->copyFile(Ljava/io/InputStream;Ljava/io/File;)Z

    .line 416
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 417
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    const/4 v0, 0x0

    .line 420
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 425
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/foobnix/tts/TTSEngine$3;->this$0:Lcom/foobnix/tts/TTSEngine;

    iget-object v3, p0, Lcom/foobnix/tts/TTSEngine$3;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget p1, p0, Lcom/foobnix/tts/TTSEngine$3;->val$page:I

    add-int/lit8 v4, p1, 0x1

    iget-object v5, p0, Lcom/foobnix/tts/TTSEngine$3;->val$folder:Ljava/lang/String;

    iget-object v6, p0, Lcom/foobnix/tts/TTSEngine$3;->val$info:Lcom/foobnix/android/utils/ResultResponse;

    iget v7, p0, Lcom/foobnix/tts/TTSEngine$3;->val$from:I

    iget v8, p0, Lcom/foobnix/tts/TTSEngine$3;->val$to:I

    invoke-virtual/range {v2 .. v8}, Lcom/foobnix/tts/TTSEngine;->speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    return-void
.end method
