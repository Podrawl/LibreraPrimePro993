.class public Lat/stefl/opendocument/java/odf/ZipEntryNotFoundException;
.super Ljava/io/FileNotFoundException;
.source "ZipEntryNotFoundException.java"


# static fields
.field private static final serialVersionUID:J = 0x3051b15b4ddc6708L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/io/FileNotFoundException;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    return-void
.end method
