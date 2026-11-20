.class public Lat/stefl/commons/io/ClosedWriter;
.super Ljava/io/Writer;
.source "ClosedWriter.java"


# static fields
.field public static final CLOSED_WRITER:Lat/stefl/commons/io/ClosedWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Lat/stefl/commons/io/ClosedWriter;

    invoke-direct {v0}, Lat/stefl/commons/io/ClosedWriter;-><init>()V

    sput-object v0, Lat/stefl/commons/io/ClosedWriter;->CLOSED_WRITER:Lat/stefl/commons/io/ClosedWriter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public write([CII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    new-instance p1, Ljava/io/IOException;

    const-string p2, "stream already closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
