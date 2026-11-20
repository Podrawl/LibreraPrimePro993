.class public interface abstract Lat/stefl/commons/util/object/ObjectTranslator;
.super Ljava/lang/Object;
.source "ObjectTranslator.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        "D:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "TS;TD;>;"
    }
.end annotation


# virtual methods
.method public abstract invert()Lat/stefl/commons/util/object/ObjectTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/commons/util/object/ObjectTranslator<",
            "TD;TS;>;"
        }
    .end annotation
.end method

.method public abstract retransform(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)TS;"
        }
    .end annotation
.end method

.method public abstract transform(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)TD;"
        }
    .end annotation
.end method
