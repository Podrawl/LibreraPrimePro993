.class Lcom/foobnix/ext/RtfExtract$1;
.super Lcom/rtfparserkit/parser/standard/StandardRtfParser;
.source "RtfExtract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ext/RtfExtract;->extract(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/rtfparserkit/parser/standard/StandardRtfParser;-><init>()V

    return-void
.end method


# virtual methods
.method public processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    .locals 0

    .line 57
    :try_start_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/rtfparserkit/parser/standard/StandardRtfParser;->processCommand(Lcom/rtfparserkit/rtf/Command;IZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 59
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
