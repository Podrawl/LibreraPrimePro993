.class Lcom/foobnix/ext/RtfExtract2$1;
.super Lcom/rtfparserkit/parser/RtfListenerAdaptor;
.source "RtfExtract2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ext/RtfExtract2;->extract(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field counter:I

.field format:Ljava/lang/String;

.field isBold:Z

.field isImage:Z

.field isItalic:Z

.field isSkip:Z

.field final synthetic val$outputDir:Ljava/lang/String;

.field final synthetic val$writer:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$outputDir:Ljava/lang/String;

    invoke-direct {p0}, Lcom/rtfparserkit/parser/RtfListenerAdaptor;-><init>()V

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->isSkip:Z

    .line 48
    const-string p2, "jpg"

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->format:Ljava/lang/String;

    .line 49
    iput p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->counter:I

    return-void
.end method


# virtual methods
.method public processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    .locals 0

    .line 112
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->b:Lcom/rtfparserkit/rtf/Command;

    const/4 p3, 0x0

    if-ne p1, p2, :cond_0

    .line 113
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract2$1;->isBold:Z

    .line 115
    :cond_0
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->i:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_1

    .line 116
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract2$1;->isItalic:Z

    .line 118
    :cond_1
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->cbpat:Lcom/rtfparserkit/rtf/Command;

    const-string p3, "<br/>"

    if-ne p1, p2, :cond_2

    .line 119
    iget-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 121
    :cond_2
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->par:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_3

    .line 122
    iget-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 124
    :cond_3
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->line:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_4

    .line 125
    iget-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 128
    :cond_4
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->pngblip:Lcom/rtfparserkit/rtf/Command;

    const/4 p3, 0x1

    if-ne p1, p2, :cond_5

    .line 129
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract2$1;->isImage:Z

    .line 130
    const-string p2, "png"

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->format:Ljava/lang/String;

    .line 132
    :cond_5
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->jpegblip:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_6

    .line 133
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract2$1;->isImage:Z

    .line 134
    const-string p2, "jpg"

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract2$1;->format:Ljava/lang/String;

    .line 136
    :cond_6
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->fcharset:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->datastore:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->themedata:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->datafield:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->colorschememapping:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->latentstyles:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->template:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->cs:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->falt:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->panose:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_8

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->wmetafile:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_7

    goto :goto_0

    :cond_7
    return-void

    .line 152
    :cond_8
    :goto_0
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract2$1;->isSkip:Z

    return-void
.end method

.method public processGroupEnd()V
    .locals 1

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isBold:Z

    .line 104
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isItalic:Z

    .line 105
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isImage:Z

    .line 106
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isSkip:Z

    return-void
.end method

.method public processGroupStart()V
    .locals 1

    const/4 v0, 0x0

    .line 96
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isBold:Z

    .line 97
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isItalic:Z

    .line 98
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->isImage:Z

    return-void
.end method

.method public processString(Ljava/lang/String;)V
    .locals 5

    const-string v0, "<img src=\'"

    const-string v1, "image"

    .line 53
    iget-boolean v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->isSkip:Z

    if-eqz v2, :cond_0

    .line 54
    const-string v0, "Skip text"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 58
    :cond_0
    iget-boolean v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->isBold:Z

    if-eqz v2, :cond_1

    .line 59
    iget-object v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    const-string v3, "<b>"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 61
    :cond_1
    iget-boolean v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->isItalic:Z

    if-eqz v2, :cond_2

    .line 62
    iget-object v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    const-string v3, "<i>"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 65
    :cond_2
    iget-boolean v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->isImage:Z

    if-eqz v2, :cond_3

    .line 67
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/foobnix/ext/RtfExtract2$1;->counter:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/foobnix/ext/RtfExtract2$1;->counter:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".rtf."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ext/RtfExtract2$1;->format:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 68
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$outputDir:Ljava/lang/String;

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 69
    invoke-static {p1}, Lcom/rtfparserkit/utils/HexUtils;->parseHexString(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 70
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 71
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 73
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' />"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 76
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 78
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_4

    .line 79
    invoke-static {p1}, Landroid/text/TextUtils;->htmlEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 80
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 85
    :cond_4
    :goto_0
    iget-boolean p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->isBold:Z

    if-eqz p1, :cond_5

    .line 86
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    const-string v0, "</b>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 88
    :cond_5
    iget-boolean p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->isItalic:Z

    if-eqz p1, :cond_6

    .line 89
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract2$1;->val$writer:Ljava/io/PrintWriter;

    const-string v0, "</i>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    :cond_6
    return-void
.end method
