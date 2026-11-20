.class Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.super Ljava/lang/Object;
.source "WmfObject.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiObject;


# instance fields
.field public id:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;->id:I

    return-void
.end method


# virtual methods
.method public getID()I
    .locals 1

    .line 13
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;->id:I

    return v0
.end method
