.class public final synthetic Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, [B

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->$r8$lambda$4pBbdZRRCaAPukdCTwk31QKdumw([B)Ljava/io/ByteArrayInputStream;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    return-object p1
.end method
