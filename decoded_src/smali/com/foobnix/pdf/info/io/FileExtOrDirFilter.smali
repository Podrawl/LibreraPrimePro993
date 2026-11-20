.class public Lcom/foobnix/pdf/info/io/FileExtOrDirFilter;
.super Lcom/foobnix/pdf/info/io/FileExtFilter;
.source "FileExtOrDirFilter.java"


# direct methods
.method public constructor <init>([Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/info/io/FileExtFilter;-><init>([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 1

    .line 13
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 16
    :cond_0
    invoke-super {p0, p1}, Lcom/foobnix/pdf/info/io/FileExtFilter;->accept(Ljava/io/File;)Z

    move-result p1

    return p1
.end method
