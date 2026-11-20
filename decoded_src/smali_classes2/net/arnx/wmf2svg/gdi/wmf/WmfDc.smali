.class public Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;
.super Ljava/lang/Object;
.source "WmfDc.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private brush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

.field private cx:I

.field private cy:I

.field private font:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

.field private pen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

.field private textAlign:I

.field private vh:I

.field private vox:I

.field private voy:I

.field private vsx:D

.field private vsy:D

.field private vw:I

.field private vx:I

.field private vy:I

.field private wox:I

.field private woy:I

.field private wsx:D

.field private wsy:D


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wox:I

    .line 29
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->woy:I

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 32
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wsx:D

    .line 33
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wsy:D

    .line 36
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vx:I

    .line 37
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vy:I

    .line 38
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vw:I

    .line 39
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vh:I

    .line 42
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vox:I

    .line 43
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->voy:I

    .line 46
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vsx:D

    .line 47
    iput-wide v1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vsy:D

    .line 50
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->cx:I

    .line 51
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->cy:I

    .line 53
    iput v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->textAlign:I

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->brush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    .line 56
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->font:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    .line 57
    iput-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->pen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    return-void
.end method


# virtual methods
.method public getBrush()Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;
    .locals 1

    .line 125
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->brush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    return-object v0
.end method

.method public getFont()Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;
    .locals 1

    .line 133
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->font:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    return-object v0
.end method

.method public getPen()Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;
    .locals 1

    .line 141
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->pen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    return-object v0
.end method

.method public getTextAlign()I
    .locals 1

    .line 117
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->textAlign:I

    return v0
.end method

.method public moveToEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 109
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->cx:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 110
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->cy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 112
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->cx:I

    .line 113
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->cy:I

    return-void
.end method

.method public offsetViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 94
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vox:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 95
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->voy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 97
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vox:I

    .line 98
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->voy:I

    return-void
.end method

.method public offsetWindowOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 61
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wox:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 62
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->woy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 64
    :cond_0
    iget p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wox:I

    add-int/2addr p3, p1

    iput p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wox:I

    .line 65
    iget p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->woy:I

    add-int/2addr p1, p2

    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->woy:I

    return-void
.end method

.method public scaleViewportExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 4

    .line 103
    iget-wide v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vsx:D

    int-to-double v2, p1

    mul-double/2addr v0, v2

    int-to-double p1, p2

    div-double/2addr v0, p1

    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vsx:D

    .line 104
    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vsy:D

    int-to-double v0, p3

    mul-double/2addr p1, v0

    int-to-double p3, p4

    div-double/2addr p1, p3

    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vsy:D

    return-void
.end method

.method public scaleWindowExtEx(IIIILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 4

    .line 70
    iget-wide v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wsx:D

    int-to-double v2, p1

    mul-double/2addr v0, v2

    int-to-double p1, p2

    div-double/2addr v0, p1

    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wsx:D

    .line 71
    iget-wide p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wsy:D

    int-to-double v0, p3

    mul-double/2addr p1, v0

    int-to-double p3, p4

    div-double/2addr p1, p3

    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->wsy:D

    return-void
.end method

.method public setBrush(Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->brush:Lnet/arnx/wmf2svg/gdi/wmf/WmfBrush;

    return-void
.end method

.method public setFont(Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->font:Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;

    return-void
.end method

.method public setPen(Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->pen:Lnet/arnx/wmf2svg/gdi/wmf/WmfPen;

    return-void
.end method

.method public setTextAlign(I)V
    .locals 0

    .line 121
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->textAlign:I

    return-void
.end method

.method public setViewportExtEx(IILnet/arnx/wmf2svg/gdi/Size;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 85
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vw:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Size;->width:I

    .line 86
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vh:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Size;->height:I

    .line 88
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vw:I

    .line 89
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vh:I

    return-void
.end method

.method public setViewportOrgEx(IILnet/arnx/wmf2svg/gdi/Point;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 76
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vx:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->x:I

    .line 77
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vy:I

    iput v0, p3, Lnet/arnx/wmf2svg/gdi/Point;->y:I

    .line 79
    :cond_0
    iput p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vx:I

    .line 80
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfDc;->vy:I

    return-void
.end method
