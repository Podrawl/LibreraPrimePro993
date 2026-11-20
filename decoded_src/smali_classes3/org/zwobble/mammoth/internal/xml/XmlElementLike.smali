.class public interface abstract Lorg/zwobble/mammoth/internal/xml/XmlElementLike;
.super Ljava/lang/Object;
.source "XmlElementLike.java"


# virtual methods
.method public abstract findChild(Ljava/lang/String;)Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation
.end method

.method public abstract findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;
.end method

.method public abstract getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getChildren()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation
.end method

.method public abstract hasChild(Ljava/lang/String;)Z
.end method
