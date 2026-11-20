.class public Lorg/emdev/utils/MatrixUtils;
.super Ljava/lang/Object;
.source "MatrixUtils.java"


# static fields
.field private static final objects:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Lorg/emdev/utils/MatrixUtils$1;

    invoke-direct {v0}, Lorg/emdev/utils/MatrixUtils$1;-><init>()V

    sput-object v0, Lorg/emdev/utils/MatrixUtils;->objects:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Landroid/graphics/Matrix;
    .locals 1

    .line 16
    sget-object v0, Lorg/emdev/utils/MatrixUtils;->objects:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Matrix;

    .line 17
    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    return-object v0
.end method
