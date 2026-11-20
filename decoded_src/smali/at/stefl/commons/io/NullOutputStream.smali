.class public Lat/stefl/commons/io/NullOutputStream;
.super Ljava/io/OutputStream;
.source "NullOutputStream.java"


# static fields
.field public static final NULL:Lat/stefl/commons/io/NullOutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Lat/stefl/commons/io/NullOutputStream;

    invoke-direct {v0}, Lat/stefl/commons/io/NullOutputStream;-><init>()V

    sput-object v0, Lat/stefl/commons/io/NullOutputStream;->NULL:Lat/stefl/commons/io/NullOutputStream;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 0

    return-void
.end method

.method public write([B)V
    .locals 0

    return-void
.end method

.method public write([BII)V
    .locals 0

    return-void
.end method
