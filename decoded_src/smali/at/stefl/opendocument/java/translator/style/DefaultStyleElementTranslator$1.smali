.class synthetic Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator$1;
.super Ljava/lang/Object;
.source "DefaultStyleElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 136
    invoke-static {}, Lat/stefl/commons/lwxml/LWXMLEvent;->values()[Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    :try_start_0
    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
