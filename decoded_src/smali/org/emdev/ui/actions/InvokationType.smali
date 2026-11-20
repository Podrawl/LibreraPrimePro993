.class public final enum Lorg/emdev/ui/actions/InvokationType;
.super Ljava/lang/Enum;
.source "InvokationType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/emdev/ui/actions/InvokationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/emdev/ui/actions/InvokationType;

.field public static final enum AsyncUI:Lorg/emdev/ui/actions/InvokationType;

.field public static final enum Direct:Lorg/emdev/ui/actions/InvokationType;

.field public static final enum SeparatedThread:Lorg/emdev/ui/actions/InvokationType;


# direct methods
.method private static synthetic $values()[Lorg/emdev/ui/actions/InvokationType;
    .locals 3

    .line 10
    sget-object v0, Lorg/emdev/ui/actions/InvokationType;->AsyncUI:Lorg/emdev/ui/actions/InvokationType;

    sget-object v1, Lorg/emdev/ui/actions/InvokationType;->SeparatedThread:Lorg/emdev/ui/actions/InvokationType;

    sget-object v2, Lorg/emdev/ui/actions/InvokationType;->Direct:Lorg/emdev/ui/actions/InvokationType;

    filled-new-array {v0, v1, v2}, [Lorg/emdev/ui/actions/InvokationType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 15
    new-instance v0, Lorg/emdev/ui/actions/InvokationType;

    const-string v1, "AsyncUI"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/emdev/ui/actions/InvokationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/emdev/ui/actions/InvokationType;->AsyncUI:Lorg/emdev/ui/actions/InvokationType;

    .line 19
    new-instance v0, Lorg/emdev/ui/actions/InvokationType;

    const-string v1, "SeparatedThread"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/emdev/ui/actions/InvokationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/emdev/ui/actions/InvokationType;->SeparatedThread:Lorg/emdev/ui/actions/InvokationType;

    .line 23
    new-instance v0, Lorg/emdev/ui/actions/InvokationType;

    const-string v1, "Direct"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/emdev/ui/actions/InvokationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/emdev/ui/actions/InvokationType;->Direct:Lorg/emdev/ui/actions/InvokationType;

    .line 10
    invoke-static {}, Lorg/emdev/ui/actions/InvokationType;->$values()[Lorg/emdev/ui/actions/InvokationType;

    move-result-object v0

    sput-object v0, Lorg/emdev/ui/actions/InvokationType;->$VALUES:[Lorg/emdev/ui/actions/InvokationType;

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

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/emdev/ui/actions/InvokationType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 10
    const-class v0, Lorg/emdev/ui/actions/InvokationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/emdev/ui/actions/InvokationType;

    return-object p0
.end method

.method public static values()[Lorg/emdev/ui/actions/InvokationType;
    .locals 1

    .line 10
    sget-object v0, Lorg/emdev/ui/actions/InvokationType;->$VALUES:[Lorg/emdev/ui/actions/InvokationType;

    invoke-virtual {v0}, [Lorg/emdev/ui/actions/InvokationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/emdev/ui/actions/InvokationType;

    return-object v0
.end method
