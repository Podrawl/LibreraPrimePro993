.class public Lat/stefl/commons/util/iterator/EnumerationIterator;
.super Lat/stefl/commons/util/iterator/AbstractIterator;
.source "EnumerationIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/AbstractIterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final enumeration:Ljava/util/Enumeration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Enumeration<",
            "+TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Enumeration;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Enumeration<",
            "+TE;>;)V"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Lat/stefl/commons/util/iterator/AbstractIterator;-><init>()V

    .line 10
    iput-object p1, p0, Lat/stefl/commons/util/iterator/EnumerationIterator;->enumeration:Ljava/util/Enumeration;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 15
    iget-object v0, p0, Lat/stefl/commons/util/iterator/EnumerationIterator;->enumeration:Ljava/util/Enumeration;

    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lat/stefl/commons/util/iterator/EnumerationIterator;->enumeration:Ljava/util/Enumeration;

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
