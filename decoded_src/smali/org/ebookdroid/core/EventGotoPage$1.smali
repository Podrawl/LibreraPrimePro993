.class synthetic Lorg/ebookdroid/core/EventGotoPage$1;
.super Ljava/lang/Object;
.source "EventGotoPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/EventGotoPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$ebookdroid$common$settings$types$DocumentViewMode:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 120
    invoke-static {}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->values()[Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/ebookdroid/core/EventGotoPage$1;->$SwitchMap$org$ebookdroid$common$settings$types$DocumentViewMode:[I

    :try_start_0
    sget-object v1, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->HORIZONTAL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-virtual {v1}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lorg/ebookdroid/core/EventGotoPage$1;->$SwitchMap$org$ebookdroid$common$settings$types$DocumentViewMode:[I

    sget-object v1, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-virtual {v1}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
