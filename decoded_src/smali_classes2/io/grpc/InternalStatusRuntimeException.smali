.class Lio/grpc/InternalStatusRuntimeException;
.super Lio/grpc/StatusRuntimeException;
.source "InternalStatusRuntimeException.java"


# static fields
.field private static final serialVersionUID:J


# direct methods
.method public constructor <init>(Lio/grpc/Status;Lio/grpc/Metadata;)V
    .locals 0
    .param p2    # Lio/grpc/Metadata;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 32
    invoke-direct {p0, p1, p2}, Lio/grpc/StatusRuntimeException;-><init>(Lio/grpc/Status;Lio/grpc/Metadata;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
    .locals 0

    monitor-enter p0

    .line 37
    monitor-exit p0

    return-object p0
.end method
