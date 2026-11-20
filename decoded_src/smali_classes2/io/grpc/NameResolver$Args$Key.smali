.class public final Lio/grpc/NameResolver$Args$Key;
.super Ljava/lang/Object;
.source "NameResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/grpc/NameResolver$Args;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Key"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final debugString:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 634
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 635
    iput-object p1, p0, Lio/grpc/NameResolver$Args$Key;->debugString:Ljava/lang/String;

    return-void
.end method

.method public static create(Ljava/lang/String;)Lio/grpc/NameResolver$Args$Key;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Lio/grpc/NameResolver$Args$Key<",
            "TT;>;"
        }
    .end annotation

    .line 651
    new-instance v0, Lio/grpc/NameResolver$Args$Key;

    invoke-direct {v0, p0}, Lio/grpc/NameResolver$Args$Key;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 640
    iget-object v0, p0, Lio/grpc/NameResolver$Args$Key;->debugString:Ljava/lang/String;

    return-object v0
.end method
