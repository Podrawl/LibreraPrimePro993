.class public Lorg/zwobble/mammoth/internal/archives/Archives;
.super Ljava/lang/Object;
.source "Archives.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInputStream(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    invoke-interface {p0, p1}, Lorg/zwobble/mammoth/internal/archives/Archive;->tryGetInputStream(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/archives/Archives$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/archives/Archives$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 9
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/InputStream;

    return-object p0
.end method

.method static synthetic lambda$getInputStream$0(Ljava/lang/String;)Ljava/io/IOException;
    .locals 3

    .line 9
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing entry in file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
