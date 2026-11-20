.class public Lat/stefl/commons/util/primitive/ByteReference;
.super Ljava/lang/Object;
.source "ByteReference.java"

# interfaces
.implements Lat/stefl/commons/util/primitive/PrimitiveReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/primitive/PrimitiveReference<",
        "Ljava/lang/Byte;",
        ">;"
    }
.end annotation


# static fields
.field public static final PRIMITIVE_CLASS:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static final WRAPPER_CLASS:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public value:B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    const-class v0, Ljava/lang/Byte;

    sput-object v0, Lat/stefl/commons/util/primitive/ByteReference;->WRAPPER_CLASS:Ljava/lang/Class;

    .line 7
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    sput-object v0, Lat/stefl/commons/util/primitive/ByteReference;->PRIMITIVE_CLASS:Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(B)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-byte p1, p0, Lat/stefl/commons/util/primitive/ByteReference;->value:B

    return-void
.end method


# virtual methods
.method public getPrimitiveClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 29
    sget-object v0, Lat/stefl/commons/util/primitive/ByteReference;->PRIMITIVE_CLASS:Ljava/lang/Class;

    return-object v0
.end method

.method public getWrapper()Ljava/lang/Byte;
    .locals 1

    .line 19
    iget-byte v0, p0, Lat/stefl/commons/util/primitive/ByteReference;->value:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getWrapper()Ljava/lang/Object;
    .locals 1

    .line 3
    invoke-virtual {p0}, Lat/stefl/commons/util/primitive/ByteReference;->getWrapper()Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method

.method public getWrapperClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 24
    sget-object v0, Lat/stefl/commons/util/primitive/ByteReference;->WRAPPER_CLASS:Ljava/lang/Class;

    return-object v0
.end method
