.class public Lat/stefl/commons/util/primitive/FloatReference;
.super Ljava/lang/Object;
.source "FloatReference.java"

# interfaces
.implements Lat/stefl/commons/util/primitive/PrimitiveReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/primitive/PrimitiveReference<",
        "Ljava/lang/Float;",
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
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public value:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    const-class v0, Ljava/lang/Float;

    sput-object v0, Lat/stefl/commons/util/primitive/FloatReference;->WRAPPER_CLASS:Ljava/lang/Class;

    .line 7
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sput-object v0, Lat/stefl/commons/util/primitive/FloatReference;->PRIMITIVE_CLASS:Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(F)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lat/stefl/commons/util/primitive/FloatReference;->value:F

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
    sget-object v0, Lat/stefl/commons/util/primitive/FloatReference;->PRIMITIVE_CLASS:Ljava/lang/Class;

    return-object v0
.end method

.method public getWrapper()Ljava/lang/Float;
    .locals 1

    .line 19
    iget v0, p0, Lat/stefl/commons/util/primitive/FloatReference;->value:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getWrapper()Ljava/lang/Object;
    .locals 1

    .line 3
    invoke-virtual {p0}, Lat/stefl/commons/util/primitive/FloatReference;->getWrapper()Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method

.method public getWrapperClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 24
    sget-object v0, Lat/stefl/commons/util/primitive/FloatReference;->WRAPPER_CLASS:Ljava/lang/Class;

    return-object v0
.end method
