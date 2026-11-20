.class public Lorg/zwobble/mammoth/internal/util/PassThroughException;
.super Ljava/lang/RuntimeException;
.source "PassThroughException.java"


# instance fields
.field private final exception:Ljava/io/IOException;


# direct methods
.method public constructor <init>(Ljava/io/IOException;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 26
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/PassThroughException;->exception:Ljava/io/IOException;

    return-void
.end method

.method public static unwrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/util/SupplierWithException<",
            "TT;",
            "Ljava/io/IOException;",
            ">;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    :try_start_0
    invoke-interface {p0}, Lorg/zwobble/mammoth/internal/util/SupplierWithException;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Lorg/zwobble/mammoth/internal/util/PassThroughException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 18
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/util/PassThroughException;->exception:Ljava/io/IOException;

    throw p0
.end method

.method public static wrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/util/SupplierWithException<",
            "TT;",
            "Ljava/io/IOException;",
            ">;)TT;"
        }
    .end annotation

    .line 8
    :try_start_0
    invoke-interface {p0}, Lorg/zwobble/mammoth/internal/util/SupplierWithException;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 10
    new-instance v0, Lorg/zwobble/mammoth/internal/util/PassThroughException;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method
