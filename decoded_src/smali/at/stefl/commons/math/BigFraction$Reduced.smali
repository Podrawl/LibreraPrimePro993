.class final enum Lat/stefl/commons/math/BigFraction$Reduced;
.super Ljava/lang/Enum;
.source "BigFraction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/math/BigFraction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Reduced"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/commons/math/BigFraction$Reduced;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/commons/math/BigFraction$Reduced;

.field public static final enum NO:Lat/stefl/commons/math/BigFraction$Reduced;

.field public static final enum YES:Lat/stefl/commons/math/BigFraction$Reduced;


# direct methods
.method private static synthetic $values()[Lat/stefl/commons/math/BigFraction$Reduced;
    .locals 2

    .line 54
    sget-object v0, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    sget-object v1, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    filled-new-array {v0, v1}, [Lat/stefl/commons/math/BigFraction$Reduced;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 55
    new-instance v0, Lat/stefl/commons/math/BigFraction$Reduced;

    const-string v1, "YES"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/BigFraction$Reduced;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    new-instance v0, Lat/stefl/commons/math/BigFraction$Reduced;

    const-string v1, "NO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/BigFraction$Reduced;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    .line 54
    invoke-static {}, Lat/stefl/commons/math/BigFraction$Reduced;->$values()[Lat/stefl/commons/math/BigFraction$Reduced;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BigFraction$Reduced;->$VALUES:[Lat/stefl/commons/math/BigFraction$Reduced;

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

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/commons/math/BigFraction$Reduced;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 54
    const-class v0, Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/commons/math/BigFraction$Reduced;

    return-object p0
.end method

.method public static values()[Lat/stefl/commons/math/BigFraction$Reduced;
    .locals 1

    .line 54
    sget-object v0, Lat/stefl/commons/math/BigFraction$Reduced;->$VALUES:[Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-virtual {v0}, [Lat/stefl/commons/math/BigFraction$Reduced;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/commons/math/BigFraction$Reduced;

    return-object v0
.end method
