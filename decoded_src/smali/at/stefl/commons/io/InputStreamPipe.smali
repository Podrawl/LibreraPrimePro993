.class public Lat/stefl/commons/io/InputStreamPipe;
.super Ljava/lang/Object;
.source "InputStreamPipe.java"


# instance fields
.field private final in:Ljava/io/InputStream;

.field private final out:Ljava/io/OutputStream;

.field private pipeThread:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetin(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/InputStream;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/io/InputStreamPipe;->in:Ljava/io/InputStream;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetout(Lat/stefl/commons/io/InputStreamPipe;)Ljava/io/OutputStream;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/io/InputStreamPipe;->out:Ljava/io/OutputStream;

    return-object p0
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Lat/stefl/commons/io/InputStreamPipe$1;

    const-string v1, "@T InputStreamPipe"

    invoke-direct {v0, p0, v1}, Lat/stefl/commons/io/InputStreamPipe$1;-><init>(Lat/stefl/commons/io/InputStreamPipe;Ljava/lang/String;)V

    iput-object v0, p0, Lat/stefl/commons/io/InputStreamPipe;->pipeThread:Ljava/lang/Thread;

    .line 33
    iput-object p1, p0, Lat/stefl/commons/io/InputStreamPipe;->in:Ljava/io/InputStream;

    .line 34
    iput-object p2, p0, Lat/stefl/commons/io/InputStreamPipe;->out:Ljava/io/OutputStream;

    .line 35
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 43
    iget-object v0, p0, Lat/stefl/commons/io/InputStreamPipe;->pipeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 46
    :try_start_0
    invoke-virtual {p0}, Lat/stefl/commons/io/InputStreamPipe;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public join()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lat/stefl/commons/io/InputStreamPipe;->pipeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    return-void
.end method
