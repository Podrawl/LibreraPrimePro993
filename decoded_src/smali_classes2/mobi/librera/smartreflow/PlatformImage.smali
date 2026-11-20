.class public interface abstract Lmobi/librera/smartreflow/PlatformImage;
.super Ljava/lang/Object;
.source "PlatformImage.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final BLACK:[I

.field public static final BLUE:[I

.field public static final GREEN:[I

.field public static final MAROON:[I

.field public static final RED:[I

.field public static final WHITE:[I

.field public static final YELLOW:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xff

    const/4 v1, 0x0

    .line 4
    filled-new-array {v0, v1, v1}, [I

    move-result-object v2

    sput-object v2, Lmobi/librera/smartreflow/PlatformImage;->RED:[I

    .line 5
    filled-new-array {v1, v0, v1}, [I

    move-result-object v2

    sput-object v2, Lmobi/librera/smartreflow/PlatformImage;->GREEN:[I

    .line 6
    filled-new-array {v1, v1, v0}, [I

    move-result-object v2

    sput-object v2, Lmobi/librera/smartreflow/PlatformImage;->BLUE:[I

    .line 7
    filled-new-array {v0, v0, v0}, [I

    move-result-object v2

    sput-object v2, Lmobi/librera/smartreflow/PlatformImage;->WHITE:[I

    .line 8
    filled-new-array {v1, v1, v1}, [I

    move-result-object v2

    sput-object v2, Lmobi/librera/smartreflow/PlatformImage;->BLACK:[I

    const/16 v2, 0x80

    .line 9
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lmobi/librera/smartreflow/PlatformImage;->YELLOW:[I

    .line 10
    filled-new-array {v2, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lmobi/librera/smartreflow/PlatformImage;->MAROON:[I

    return-void
.end method


# virtual methods
.method public abstract create(II)V
.end method

.method public abstract getHeight()I
.end method

.method public abstract getImage()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getPixel(II)[I
.end method

.method public abstract getRedPixel(II)I
.end method

.method public abstract getWidth()I
.end method

.method public abstract isBlackPixel(II)Z
.end method

.method public abstract load(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public abstract load(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract setPixel(II[I)V
.end method
