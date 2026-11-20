.class Lat/stefl/commons/io/InputStreamPipe$1;
.super Ljava/lang/Thread;
.source "InputStreamPipe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/InputStreamPipe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lat/stefl/commons/io/InputStreamPipe;


# direct methods
.method constructor <init>(Lat/stefl/commons/io/InputStreamPipe;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 13
    iput-object p1, p0, Lat/stefl/commons/io/InputStreamPipe$1;->this$0:Lat/stefl/commons/io/InputStreamPipe;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 19
    :goto_0
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/io/InputStreamPipe$1;->this$0:Lat/stefl/commons/io/InputStreamPipe;

    invoke-static {v0}, Lat/stefl/commons/io/InputStreamPipe;->-$$Nest$fgetin(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-nez v1, :cond_0

    .line 20
    iget-object v1, p0, Lat/stefl/commons/io/InputStreamPipe$1;->this$0:Lat/stefl/commons/io/InputStreamPipe;

    invoke-static {v1}, Lat/stefl/commons/io/InputStreamPipe;->-$$Nest$fgetin(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    new-array v2, v2, [B

    const/4 v3, 0x0

    int-to-byte v0, v0

    .line 21
    aput-byte v0, v2, v3

    .line 22
    iget-object v0, p0, Lat/stefl/commons/io/InputStreamPipe$1;->this$0:Lat/stefl/commons/io/InputStreamPipe;

    invoke-static {v0}, Lat/stefl/commons/io/InputStreamPipe;->-$$Nest$fgetin(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    .line 24
    iget-object v0, p0, Lat/stefl/commons/io/InputStreamPipe$1;->this$0:Lat/stefl/commons/io/InputStreamPipe;

    invoke-static {v0}, Lat/stefl/commons/io/InputStreamPipe;->-$$Nest$fgetout(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 25
    iget-object v0, p0, Lat/stefl/commons/io/InputStreamPipe$1;->this$0:Lat/stefl/commons/io/InputStreamPipe;

    invoke-static {v0}, Lat/stefl/commons/io/InputStreamPipe;->-$$Nest$fgetout(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method
