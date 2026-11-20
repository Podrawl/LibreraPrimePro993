.class public final Lcom/foobnix/pdf/info/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static CustomSeek:[I = null

.field public static CustomSeek_text:I = 0x0

.field public static CustomSeek_textColor:I = 0x1

.field public static CustomSeek_value:I = 0x2

.field public static DragLinearLayout:[I = null

.field public static DragLinearLayout_placeholderView:I = 0x0

.field public static DragLinearLayout_scrollSensitiveHeight:I = 0x1

.field public static FastScrollRecyclerView:[I = null

.field public static FastScrollRecyclerView_bubbleColor:I = 0x0

.field public static FastScrollRecyclerView_bubbleTextColor:I = 0x1

.field public static FastScrollRecyclerView_handleColor:I = 0x2

.field public static FastScrollRecyclerView_hideScrollbar:I = 0x3

.field public static FastScrollRecyclerView_showTrack:I = 0x4

.field public static FastScrollRecyclerView_trackColor:I = 0x5


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const v0, 0x7f030122

    const v1, 0x7f030144

    const v2, 0x7f030118

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek:[I

    const v0, 0x7f0300e5

    const v1, 0x7f0300f6

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/R$styleable;->DragLinearLayout:[I

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/foobnix/pdf/info/R$styleable;->FastScrollRecyclerView:[I

    return-void

    :array_0
    .array-data 4
        0x7f03003a
        0x7f03003b
        0x7f0300a6
        0x7f0300a9
        0x7f030102
        0x7f030140
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
