.class Ltest/TestActivity$DrawingThread$DrawingItem;
.super Ljava/lang/Object;
.source "TestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltest/TestActivity$DrawingThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DrawingItem"
.end annotation


# instance fields
.field horizontal:Z

.field vertical:Z

.field x:I

.field y:I


# direct methods
.method public constructor <init>(Ltest/TestActivity$DrawingThread;IIZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    iput p2, p0, Ltest/TestActivity$DrawingThread$DrawingItem;->x:I

    .line 142
    iput p3, p0, Ltest/TestActivity$DrawingThread$DrawingItem;->y:I

    .line 143
    iput-boolean p4, p0, Ltest/TestActivity$DrawingThread$DrawingItem;->horizontal:Z

    .line 144
    iput-boolean p5, p0, Ltest/TestActivity$DrawingThread$DrawingItem;->vertical:Z

    return-void
.end method
