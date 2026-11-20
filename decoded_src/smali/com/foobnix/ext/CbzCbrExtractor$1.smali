.class Lcom/foobnix/ext/CbzCbrExtractor$1;
.super Ljava/lang/Object;
.source "CbzCbrExtractor.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ext/CbzCbrExtractor;->getBookCover(Ljava/lang/String;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/github/junrar/rarfile/FileHeader;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/github/junrar/rarfile/FileHeader;Lcom/github/junrar/rarfile/FileHeader;)I
    .locals 0

    .line 401
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/github/junrar/rarfile/FileHeader;->getFileNameString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 399
    check-cast p1, Lcom/github/junrar/rarfile/FileHeader;

    check-cast p2, Lcom/github/junrar/rarfile/FileHeader;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ext/CbzCbrExtractor$1;->compare(Lcom/github/junrar/rarfile/FileHeader;Lcom/github/junrar/rarfile/FileHeader;)I

    move-result p1

    return p1
.end method
