.class public interface abstract Lmobi/librera/smartreflow/SmartReflowInterface;
.super Ljava/lang/Object;
.source "SmartReflowInterface.java"


# virtual methods
.method public abstract drawObjects(Lmobi/librera/smartreflow/PlatformImage;)V
.end method

.method public abstract getStatistics()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract process(Lmobi/librera/smartreflow/PlatformImage;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract reflow(Lmobi/librera/smartreflow/PlatformImage;)V
.end method
