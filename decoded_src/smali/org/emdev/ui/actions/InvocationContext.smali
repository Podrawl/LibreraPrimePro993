.class public interface abstract annotation Lorg/emdev/ui/actions/InvocationContext;
.super Ljava/lang/Object;
.source "InvocationContext.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lorg/emdev/ui/actions/InvocationContext;
        name = .enum Lorg/emdev/ui/actions/InvokationType;->Direct:Lorg/emdev/ui/actions/InvokationType;
    .end subannotation
.end annotation


# virtual methods
.method public abstract name()Lorg/emdev/ui/actions/InvokationType;
.end method
