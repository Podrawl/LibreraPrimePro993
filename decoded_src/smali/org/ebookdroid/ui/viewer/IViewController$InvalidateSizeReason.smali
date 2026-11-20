.class public final enum Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;
.super Ljava/lang/Enum;
.source "IViewController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/ui/viewer/IViewController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "InvalidateSizeReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

.field public static final enum INIT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

.field public static final enum LAYOUT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

.field public static final enum PAGE_ALIGN:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

.field public static final enum PAGE_LOADED:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;
    .locals 4

    .line 61
    sget-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->INIT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    sget-object v1, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->LAYOUT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    sget-object v2, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_ALIGN:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    sget-object v3, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_LOADED:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    filled-new-array {v0, v1, v2, v3}, [Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 62
    new-instance v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const-string v1, "INIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->INIT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    new-instance v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const-string v1, "LAYOUT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->LAYOUT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    new-instance v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const-string v1, "PAGE_ALIGN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_ALIGN:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    new-instance v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const-string v1, "PAGE_LOADED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_LOADED:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    .line 61
    invoke-static {}, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->$values()[Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->$VALUES:[Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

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

    .line 61
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 61
    const-class v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;
    .locals 1

    .line 61
    sget-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->$VALUES:[Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    invoke-virtual {v0}, [Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    return-object v0
.end method
