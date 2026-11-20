.class public Lat/stefl/commons/util/iterator/TransformedIterator;
.super Lat/stefl/commons/util/iterator/DelegationIterator;
.source "TransformedIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E1:",
        "Ljava/lang/Object;",
        "E2:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/DelegationIterator<",
        "TE1;TE2;>;"
    }
.end annotation


# instance fields
.field private final transformer:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TE1;+TE2;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Lat/stefl/commons/util/object/ObjectTransformer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TE1;>;",
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "-TE1;+TE2;>;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0, p1}, Lat/stefl/commons/util/iterator/DelegationIterator;-><init>(Ljava/util/Iterator;)V

    .line 15
    iput-object p2, p0, Lat/stefl/commons/util/iterator/TransformedIterator;->transformer:Lat/stefl/commons/util/object/ObjectTransformer;

    return-void
.end method


# virtual methods
.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE2;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lat/stefl/commons/util/iterator/TransformedIterator;->transformer:Lat/stefl/commons/util/object/ObjectTransformer;

    iget-object v1, p0, Lat/stefl/commons/util/iterator/TransformedIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lat/stefl/commons/util/object/ObjectTransformer;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
