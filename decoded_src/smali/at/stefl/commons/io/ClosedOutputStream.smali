.class public Lat/stefl/commons/io/ClosedOutputStream;
.super Ljava/io/OutputStream;
.source "ClosedOutputStream.java"


# static fields
.field public static final CLOSED_OUTPUT_STREAM:Lat/stefl/commons/io/ClosedOutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Lat/stefl/commons/io/ClosedOutputStream;

    invoke-direct {v0}, Lat/stefl/commons/io/ClosedOutputStream;-><init>()V

    sput-object v0, Lat/stefl/commons/io/ClosedOutputStream;->CLOSED_OUTPUT_STREAM:Lat/stefl/commons/io/ClosedOutputStream;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    new-instance p1, Ljava/io/IOException;

    const-string v0, "stream already closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
