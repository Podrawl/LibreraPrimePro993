.class public abstract Lat/stefl/commons/util/collection/AbstractEntryWrapper;
.super Lat/stefl/commons/util/collection/AbstractEntry;
.source "AbstractEntryWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K1:",
        "Ljava/lang/Object;",
        "V1:",
        "Ljava/lang/Object;",
        "K2:",
        "Ljava/lang/Object;",
        "V2:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/collection/AbstractEntry<",
        "TK2;TV2;>;"
    }
.end annotation


# instance fields
.field protected final entry:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "TK1;TV1;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK1;TV1;>;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Lat/stefl/commons/util/collection/AbstractEntry;-><init>()V

    .line 11
    iput-object p1, p0, Lat/stefl/commons/util/collection/AbstractEntryWrapper;->entry:Ljava/util/Map$Entry;

    return-void
.end method
