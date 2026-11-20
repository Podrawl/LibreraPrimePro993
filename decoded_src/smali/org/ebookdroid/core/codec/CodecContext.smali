.class public interface abstract Lorg/ebookdroid/core/codec/CodecContext;
.super Ljava/lang/Object;
.source "CodecContext.java"


# virtual methods
.method public abstract getBitmapConfig()Landroid/graphics/Bitmap$Config;
.end method

.method public abstract getContextHandle()J
.end method

.method public abstract isPageSizeCacheable()Z
.end method

.method public abstract isParallelPageAccessAvailable()Z
.end method

.method public abstract isRecycled()Z
.end method

.method public abstract openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
.end method

.method public abstract recycle()V
.end method
