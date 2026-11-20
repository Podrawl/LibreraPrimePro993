.class public Lcom/foobnix/pdf/info/view/AnchorHelper;
.super Ljava/lang/Object;
.source "AnchorHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setXY(Landroid/view/View;FF)V
    .locals 0

    .line 8
    invoke-virtual {p0, p1}, Landroid/view/View;->setX(F)V

    .line 9
    invoke-virtual {p0, p2}, Landroid/view/View;->setY(F)V

    return-void
.end method
