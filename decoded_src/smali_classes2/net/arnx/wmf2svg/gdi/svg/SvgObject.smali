.class abstract Lnet/arnx/wmf2svg/gdi/svg/SvgObject;
.super Ljava/lang/Object;
.source "SvgObject.java"


# instance fields
.field private gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    return-void
.end method

.method public static toColor(I)Ljava/lang/String;
    .locals 4

    const/high16 v0, 0xff0000

    and-int/2addr v0, p0

    shr-int/lit8 v0, v0, 0x10

    const v1, 0xff00

    and-int/2addr v1, p0

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 p0, p0, 0xff

    .line 41
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "rgb("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ","

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;
    .locals 1

    .line 29
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;->gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    return-object v0
.end method

.method public toRealSize(I)I
    .locals 1

    .line 33
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->getDpi()I

    move-result v0

    mul-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x5a

    return v0
.end method
