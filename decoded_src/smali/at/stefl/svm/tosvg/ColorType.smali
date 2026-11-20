.class public final enum Lat/stefl/svm/tosvg/ColorType;
.super Ljava/lang/Enum;
.source "ColorType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/svm/tosvg/ColorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/svm/tosvg/ColorType;

.field public static final enum FILL:Lat/stefl/svm/tosvg/ColorType;

.field private static final OPACITY_ELEMENT_SUFFIX:Ljava/lang/String; = "-opacity"

.field public static final enum STROKE:Lat/stefl/svm/tosvg/ColorType;


# instance fields
.field private final colorProperty:Ljava/lang/String;

.field private final opacityProperty:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lat/stefl/svm/tosvg/ColorType;
    .locals 2

    .line 9
    sget-object v0, Lat/stefl/svm/tosvg/ColorType;->STROKE:Lat/stefl/svm/tosvg/ColorType;

    sget-object v1, Lat/stefl/svm/tosvg/ColorType;->FILL:Lat/stefl/svm/tosvg/ColorType;

    filled-new-array {v0, v1}, [Lat/stefl/svm/tosvg/ColorType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 11
    new-instance v0, Lat/stefl/svm/tosvg/ColorType;

    const-string v1, "STROKE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lat/stefl/svm/tosvg/ColorType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lat/stefl/svm/tosvg/ColorType;->STROKE:Lat/stefl/svm/tosvg/ColorType;

    new-instance v0, Lat/stefl/svm/tosvg/ColorType;

    const-string v1, "FILL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lat/stefl/svm/tosvg/ColorType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lat/stefl/svm/tosvg/ColorType;->FILL:Lat/stefl/svm/tosvg/ColorType;

    .line 9
    invoke-static {}, Lat/stefl/svm/tosvg/ColorType;->$values()[Lat/stefl/svm/tosvg/ColorType;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/tosvg/ColorType;->$VALUES:[Lat/stefl/svm/tosvg/ColorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 19
    invoke-virtual {p0}, Lat/stefl/svm/tosvg/ColorType;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/tosvg/ColorType;->colorProperty:Ljava/lang/String;

    .line 20
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-opacity"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/tosvg/ColorType;->opacityProperty:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/svm/tosvg/ColorType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 9
    const-class v0, Lat/stefl/svm/tosvg/ColorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/tosvg/ColorType;

    return-object p0
.end method

.method public static values()[Lat/stefl/svm/tosvg/ColorType;
    .locals 1

    .line 9
    sget-object v0, Lat/stefl/svm/tosvg/ColorType;->$VALUES:[Lat/stefl/svm/tosvg/ColorType;

    invoke-virtual {v0}, [Lat/stefl/svm/tosvg/ColorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/svm/tosvg/ColorType;

    return-object v0
.end method


# virtual methods
.method public getColorProperty()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lat/stefl/svm/tosvg/ColorType;->colorProperty:Ljava/lang/String;

    return-object v0
.end method

.method public getOpacityProperty()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lat/stefl/svm/tosvg/ColorType;->opacityProperty:Ljava/lang/String;

    return-object v0
.end method

.method public writeProperty(Lat/stefl/svm/object/Color;Ljava/io/Writer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lat/stefl/svm/tosvg/ColorType;->colorProperty:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 35
    const-string p1, "-opacity"

    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 36
    const-string p1, ":0"

    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 38
    :cond_0
    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 39
    invoke-static {p1}, Lat/stefl/svm/tosvg/SVGUtil;->getColorAttribute(Lat/stefl/svm/object/Color;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 42
    :goto_0
    const-string p1, ";"

    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method
