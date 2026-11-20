.class Lcom/foobnix/ext/RtfExtract$2;
.super Lcom/rtfparserkit/converter/text/AbstractTextConverter;
.source "RtfExtract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ext/RtfExtract;->extract(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field counter:I

.field format:Ljava/lang/String;

.field isImage:Z

.field stack:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/rtfparserkit/rtf/Command;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$isEnableHypens:Z

.field final synthetic val$outputDir:Ljava/lang/String;

.field final synthetic val$writer:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(ZLjava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$isEnableHypens:Z

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/foobnix/ext/RtfExtract$2;->val$fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/foobnix/ext/RtfExtract$2;->val$outputDir:Ljava/lang/String;

    invoke-direct {p0}, Lcom/rtfparserkit/converter/text/AbstractTextConverter;-><init>()V

    .line 73
    const-string p1, "jpg"

    iput-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->format:Ljava/lang/String;

    const/4 p1, 0x0

    .line 74
    iput p1, p0, Lcom/foobnix/ext/RtfExtract$2;->counter:I

    .line 134
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    return-void
.end method

.method private printText(Ljava/lang/String;)V
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v1, Lcom/rtfparserkit/rtf/Command;->par:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v1, "<p></p>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v1, Lcom/rtfparserkit/rtf/Command;->sub:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v1, "<sub>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v1, Lcom/rtfparserkit/rtf/Command;->supercmd:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 146
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v1, "<sup>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 148
    :cond_2
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v1, Lcom/rtfparserkit/rtf/Command;->b:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 149
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v1, "<b>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 151
    :cond_3
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v1, Lcom/rtfparserkit/rtf/Command;->i:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 152
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v1, "<i>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 154
    :cond_4
    iget-object v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 156
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->par:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 158
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->par:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 161
    :cond_5
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->sub:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 162
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v0, "</sub>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 163
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->sub:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 166
    :cond_6
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->supercmd:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 167
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v0, "</sup>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 168
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->supercmd:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 171
    :cond_7
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->b:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 172
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v0, "</b>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 173
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->b:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 176
    :cond_8
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->i:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 177
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v0, "</i>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 178
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    sget-object v0, Lcom/rtfparserkit/rtf/Command;->i:Lcom/rtfparserkit/rtf/Command;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_9
    return-void
.end method


# virtual methods
.method public processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    .locals 0

    .line 187
    :try_start_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/rtfparserkit/converter/text/AbstractTextConverter;->processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    const/4 p4, 0x0

    .line 189
    new-array p4, p4, [Ljava/lang/Object;

    invoke-static {p3, p4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 193
    :goto_0
    sget-object p3, Lcom/rtfparserkit/rtf/Command;->cbpat:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p3, :cond_0

    sget-object p3, Lcom/rtfparserkit/rtf/Command;->line:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p3, :cond_1

    .line 194
    :cond_0
    iget-object p3, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string p4, "<br/>"

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    :cond_1
    if-nez p2, :cond_2

    .line 199
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->i:Lcom/rtfparserkit/rtf/Command;

    if-eq p1, p2, :cond_3

    sget-object p2, Lcom/rtfparserkit/rtf/Command;->b:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_2

    goto :goto_1

    .line 202
    :cond_2
    iget-object p2, p0, Lcom/foobnix/ext/RtfExtract$2;->stack:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_3
    :goto_1
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->pngblip:Lcom/rtfparserkit/rtf/Command;

    const/4 p3, 0x1

    if-ne p1, p2, :cond_4

    .line 206
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract$2;->isImage:Z

    .line 207
    const-string p2, "png"

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract$2;->format:Ljava/lang/String;

    .line 209
    :cond_4
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->jpegblip:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_5

    .line 210
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract$2;->isImage:Z

    .line 211
    const-string p2, "jpg"

    iput-object p2, p0, Lcom/foobnix/ext/RtfExtract$2;->format:Ljava/lang/String;

    .line 213
    :cond_5
    sget-object p2, Lcom/rtfparserkit/rtf/Command;->wmetafile:Lcom/rtfparserkit/rtf/Command;

    if-ne p1, p2, :cond_6

    .line 214
    iput-boolean p3, p0, Lcom/foobnix/ext/RtfExtract$2;->isImage:Z

    .line 215
    const-string/jumbo p1, "wmf"

    iput-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->format:Ljava/lang/String;

    :cond_6
    return-void
.end method

.method public processExtractedText(Ljava/lang/String;)V
    .locals 1

    .line 80
    invoke-static {p1}, Landroid/text/TextUtils;->htmlEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 81
    iget-boolean v0, p0, Lcom/foobnix/ext/RtfExtract$2;->val$isEnableHypens:Z

    if-eqz v0, :cond_0

    .line 82
    invoke-static {p1}, Lcom/foobnix/hypen/HypenUtils;->applyHypnes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 84
    :cond_0
    invoke-direct {p0, p1}, Lcom/foobnix/ext/RtfExtract$2;->printText(Ljava/lang/String;)V

    .line 85
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return-void
.end method

.method public processString(Ljava/lang/String;)V
    .locals 7

    .line 90
    invoke-super {p0, p1}, Lcom/rtfparserkit/converter/text/AbstractTextConverter;->processString(Ljava/lang/String;)V

    .line 91
    iget-boolean v0, p0, Lcom/foobnix/ext/RtfExtract$2;->isImage:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 93
    :try_start_0
    iput-boolean v0, p0, Lcom/foobnix/ext/RtfExtract$2;->isImage:Z

    .line 95
    const-string/jumbo v1, "wmf"

    iget-object v2, p0, Lcom/foobnix/ext/RtfExtract$2;->format:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "\' />"

    const-string v3, "<img src=\'"

    if-eqz v1, :cond_0

    .line 96
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/foobnix/ext/RtfExtract$2;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Lcom/foobnix/ext/RtfExtract$2;->counter:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/foobnix/ext/RtfExtract$2;->counter:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ".png"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/foobnix/ext/RtfExtract$2;->val$outputDir:Ljava/lang/String;

    invoke-direct {v4, v5, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lnet/arnx/wmf2svg/util/ImageUtil;->testOut:Ljava/lang/String;

    .line 100
    invoke-static {p1}, Lcom/rtfparserkit/utils/HexUtils;->parseHexString(Ljava/lang/String;)[B

    move-result-object p1

    .line 101
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 103
    new-instance p1, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;

    invoke-direct {p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;-><init>()V

    .line 104
    new-instance v5, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-direct {v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;-><init>()V

    .line 105
    invoke-virtual {p1, v4, v5}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;->parse(Ljava/io/InputStream;Lnet/arnx/wmf2svg/gdi/Gdi;)V

    const/4 p1, 0x0

    .line 113
    sput-object p1, Lnet/arnx/wmf2svg/util/ImageUtil;->testOut:Ljava/lang/String;

    .line 115
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    return-void

    .line 118
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/foobnix/ext/RtfExtract$2;->val$fileName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Lcom/foobnix/ext/RtfExtract$2;->counter:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/foobnix/ext/RtfExtract$2;->counter:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ".rtf."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/foobnix/ext/RtfExtract$2;->format:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 120
    new-instance v4, Ljava/io/FileOutputStream;

    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/foobnix/ext/RtfExtract$2;->val$outputDir:Ljava/lang/String;

    invoke-direct {v5, v6, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 121
    invoke-static {p1}, Lcom/rtfparserkit/utils/HexUtils;->parseHexString(Ljava/lang/String;)[B

    move-result-object p1

    .line 122
    invoke-virtual {v4, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 123
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V

    .line 124
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 125
    iget-object p1, p0, Lcom/foobnix/ext/RtfExtract$2;->val$writer:Ljava/io/PrintWriter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 129
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
