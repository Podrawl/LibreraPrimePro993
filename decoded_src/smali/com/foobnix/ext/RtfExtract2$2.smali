.class Lcom/foobnix/ext/RtfExtract2$2;
.super Lcom/rtfparserkit/parser/RtfListenerAdaptor;
.source "RtfExtract2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ext/RtfExtract2;->getImageCover(Ljava/lang/String;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field pict:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 181
    invoke-direct {p0}, Lcom/rtfparserkit/parser/RtfListenerAdaptor;-><init>()V

    const/4 v0, 0x0

    .line 182
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$2;->pict:Z

    return-void
.end method


# virtual methods
.method public processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    .locals 0

    .line 193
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

    .line 194
    iput-boolean p1, p0, Lcom/foobnix/ext/RtfExtract2$2;->pict:Z

    return-void
.end method

.method public processString(Ljava/lang/String;)V
    .locals 1

    .line 186
    sget-object v0, Lcom/foobnix/ext/RtfExtract2;->decode:[B

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$2;->pict:Z

    if-eqz v0, :cond_0

    .line 187
    invoke-static {p1}, Lcom/rtfparserkit/utils/HexUtils;->parseHexString(Ljava/lang/String;)[B

    move-result-object p1

    sput-object p1, Lcom/foobnix/ext/RtfExtract2;->decode:[B

    :cond_0
    return-void
.end method
