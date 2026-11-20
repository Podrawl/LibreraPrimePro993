.class public abstract Lcom/foobnix/pdf/info/view/DragingPopup;
.super Ljava/lang/Object;
.source "DragingPopup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/view/DragingPopup$Place;
    }
.end annotation


# static fields
.field private static final DRAGGING_POPUPS:Ljava/lang/String; = "DraggingPopups"

.field private static MIN_WH:I = 0x0

.field protected static final PREF:Ljava/lang/String; = "PREF"

.field static cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/foobnix/pdf/info/view/DragingPopup$Place;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private anchor:Landroid/widget/FrameLayout;

.field closeRunnable:Ljava/lang/Runnable;

.field private heigth:I

.field private inflater:Landroid/view/LayoutInflater;

.field private onCloseListener:Ljava/lang/Runnable;

.field private popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

.field private popupView:Landroid/view/View;

.field private rootWidth:I

.field protected titleAction:Ljava/lang/String;

.field protected titlePopupIcon:I

.field protected titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

.field protected titleRunnable:Ljava/lang/Runnable;

.field private topHeaderLayout:Landroid/view/View;

.field private width:I


# direct methods
.method static bridge synthetic -$$Nest$fgetanchor(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpopupView(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettopHeaderLayout(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->topHeaderLayout:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msaveLayout(Lcom/foobnix/pdf/info/view/DragingPopup;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->saveLayout()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetMIN_WH()I
    .locals 1

    sget v0, Lcom/foobnix/pdf/info/view/DragingPopup;->MIN_WH:I

    return v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    const/16 v0, 0x32

    .line 36
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/view/DragingPopup;->MIN_WH:I

    return-void
.end method

.method public constructor <init>(ILandroid/widget/FrameLayout;II)V
    .locals 1

    .line 65
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;)V
    .locals 1

    const/16 v0, 0xfa

    .line 60
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V
    .locals 6

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingPopup$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$1;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->closeRunnable:Ljava/lang/Runnable;

    .line 69
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->dialog_is_open:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;[Ljava/lang/String;)V

    .line 71
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    .line 72
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isXLargeScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    int-to-double v0, p3

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v0, v4

    double-to-int p3, v0

    int-to-double v0, p4

    mul-double/2addr v0, v4

    double-to-int p4, v0

    .line 76
    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    if-le v0, v1, :cond_1

    int-to-double v0, p3

    const-wide/high16 v4, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v0, v4

    double-to-int p3, v0

    .line 79
    :cond_1
    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->width:I

    .line 80
    invoke-static {p4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p3

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result p4

    const/16 v0, 0x28

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    sub-int/2addr p4, v0

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->heigth:I

    .line 82
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->inflater:Landroid/view/LayoutInflater;

    .line 84
    sget p4, Lcom/foobnix/pdf/info/R$layout;->drag_popup:I

    const/4 v0, 0x0

    invoke-virtual {p3, p4, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    .line 85
    sget p4, Lcom/foobnix/pdf/info/R$id;->droid:I

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    const/16 p4, 0x8

    .line 86
    invoke-virtual {p3, p4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 88
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p4, Lcom/foobnix/pdf/info/R$id;->topLayout:I

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->topHeaderLayout:Landroid/view/View;

    const/16 p4, 0xe6

    .line 89
    invoke-static {p3, p4}, Lcom/foobnix/pdf/info/TintUtil;->setTintBgSimple(Landroid/view/View;I)V

    .line 91
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p4, Lcom/foobnix/pdf/info/R$id;->popupContent:I

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/foobnix/pdf/info/view/MyFrameLayout;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

    .line 93
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p4, Lcom/foobnix/pdf/info/R$id;->dialogTitle:I

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 94
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/R$id;->closePopup:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 97
    new-array p3, v2, [Landroid/view/View;

    aput-object p1, p3, v3

    invoke-static {p3}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 98
    new-instance p3, Lcom/foobnix/pdf/info/view/DragingPopup$2;

    invoke-direct {p3, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$2;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->rootWidth:I

    .line 109
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->postAction()V

    .line 110
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

    new-instance p2, Lcom/foobnix/pdf/info/view/DragingPopup$3;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$3;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/MyFrameLayout;->setOnEventDetected(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static loadCache(Landroid/content/Context;)V
    .locals 5

    const/4 v0, 0x0

    .line 121
    :try_start_0
    sget-object v1, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 122
    const-string v1, "DraggingPopups"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 124
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 125
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 126
    sget-object v3, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->fromString(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup$Place;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    .line 129
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static resetCache(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    .line 135
    :try_start_0
    sget-object v1, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 136
    const-string v1, "DraggingPopups"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 137
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 139
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static saveCache(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    .line 145
    :try_start_0
    const-string v1, "DraggingPopups"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 146
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 147
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 148
    sget-object v1, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 149
    sget-object v3, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/DragingPopup$Place;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 151
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 153
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method private saveLayout()V
    .locals 6

    .line 436
    :try_start_0
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/view/DragingPopup$Place;-><init>()V

    .line 437
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getX()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->x:I

    .line 438
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getY()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->y:I

    .line 439
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v1, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->width:I

    .line 440
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v1, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->height:I

    .line 442
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->getTAG()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 443
    sget-object v2, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    const-string v2, "Anchor Save"

    iget v3, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->y:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->width:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, v0, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->height:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v3, v4, v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 446
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public beforeCreate()V
    .locals 0

    return-void
.end method

.method public closeDialog()V
    .locals 2

    .line 422
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 423
    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->saveLayout()V

    .line 425
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 426
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->onCloseListener:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 427
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 429
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 430
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 431
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method

.method public abstract getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end method

.method public getTAG()Ljava/lang/String;
    .locals 3

    .line 451
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 452
    const-string v1, "PREF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    return-object v0
.end method

.method public initState()V
    .locals 6

    .line 174
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->getTAG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 175
    sget-object v1, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 176
    sget-object v1, Lcom/foobnix/pdf/info/view/DragingPopup;->cache:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;

    .line 177
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    iget v3, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->x:I

    int-to-float v3, v3

    iget v4, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->y:I

    int-to-float v4, v4

    invoke-static {v2, v3, v4}, Lcom/foobnix/pdf/info/view/AnchorHelper;->setXY(Landroid/view/View;FF)V

    .line 178
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->width:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 179
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->height:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 181
    const-string v2, "Anchor Load"

    iget v3, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->y:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->width:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v1, v1, Lcom/foobnix/pdf/info/view/DragingPopup$Place;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v3, v4, v5, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 183
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v1

    iget v2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->width:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v2

    iget v3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->heigth:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-static {v0, v1, v2}, Lcom/foobnix/pdf/info/view/AnchorHelper;->setXY(Landroid/view/View;FF)V

    .line 186
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->width:I

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 187
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->heigth:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 188
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 191
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public isVisible()Z
    .locals 1

    .line 418
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public postAction()V
    .locals 2

    const/4 v0, 0x0

    .line 167
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "postAction"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public realod()V
    .locals 2

    .line 212
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyFrameLayout;->removeAllViews()V

    .line 213
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->inflater:Landroid/view/LayoutInflater;

    invoke-virtual {p0, v1}, Lcom/foobnix/pdf/info/view/DragingPopup;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyFrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public requestLayout()V
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setOnCloseListener(Ljava/lang/Runnable;)Lcom/foobnix/pdf/info/view/DragingPopup;
    .locals 0

    .line 460
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->onCloseListener:Ljava/lang/Runnable;

    return-object p0
.end method

.method public setTitlePopupIcon(I)V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/R$id;->onIconAction:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 218
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public show(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/DragingPopup;
    .locals 1

    const/4 v0, 0x0

    .line 202
    invoke-virtual {p0, p1, v0, v0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-object p0
.end method

.method public show(Ljava/lang/String;Z)Lcom/foobnix/pdf/info/view/DragingPopup;
    .locals 1

    const/4 v0, 0x0

    .line 207
    invoke-virtual {p0, p1, p2, v0}, Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;

    return-object p0
.end method

.method public show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;
    .locals 3

    .line 224
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->postAction()V

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    .line 227
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getTag()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 228
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_0

    .line 229
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-object p0

    .line 232
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    if-nez p3, :cond_1

    return-object p0

    .line 240
    :cond_1
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 243
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyFrameLayout;->removeAllViews()V

    .line 244
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->beforeCreate()V

    .line 246
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p2, Lcom/foobnix/pdf/info/R$id;->onTitleAction:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 248
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->titleAction:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 249
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 250
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/R$id;->onTitleAction1:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 251
    new-instance p2, Lcom/foobnix/pdf/info/view/DragingPopup$4;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$4;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    goto :goto_0

    .line 263
    :cond_3
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 264
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p2, Lcom/foobnix/pdf/info/R$id;->onTitleAction1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    const/4 p1, 0x1

    .line 269
    :try_start_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->inflater:Landroid/view/LayoutInflater;

    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/info/view/DragingPopup;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 271
    new-array p3, v1, [Ljava/lang/Object;

    invoke-static {p2, p3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 272
    new-instance p3, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 273
    move-object v2, p3

    check-cast v2, Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/android/utils/LOG;->toString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    move-object p2, p3

    .line 277
    :goto_1
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupContent:Lcom/foobnix/pdf/info/view/MyFrameLayout;

    invoke-virtual {p3, p2}, Lcom/foobnix/pdf/info/view/MyFrameLayout;->addView(Landroid/view/View;)V

    .line 280
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/R$id;->onIconAction:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    .line 281
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    if-nez p3, :cond_4

    .line 282
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 283
    iget p3, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->titlePopupIcon:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 285
    :cond_4
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 286
    new-instance p3, Lcom/foobnix/pdf/info/view/DragingPopup$5;

    invoke-direct {p3, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$5;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    :goto_2
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 298
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 300
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/TxtUtils;->updateAllLinks(Landroid/view/View;Z)V

    .line 302
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 303
    new-instance p1, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->anchor:Landroid/widget/FrameLayout;

    invoke-direct {p1, p2, p0}, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;-><init>(Landroid/view/View;Lcom/foobnix/pdf/info/view/DragingPopup;)V

    .line 304
    new-instance p2, Lcom/foobnix/pdf/info/view/DragingPopup$6;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$6;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->setOnMoveFinish(Ljava/lang/Runnable;)V

    .line 311
    new-instance p2, Lcom/foobnix/pdf/info/view/DragingPopup$7;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$7;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->setOnEventDetected(Ljava/lang/Runnable;)V

    .line 318
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->topHeaderLayout:Landroid/view/View;

    new-instance p3, Lcom/foobnix/pdf/info/view/DragingPopup$8;

    invoke-direct {p3, p0, p1}, Lcom/foobnix/pdf/info/view/DragingPopup$8;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 334
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->initState()V

    .line 336
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p2, Lcom/foobnix/pdf/info/R$id;->rigth:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 337
    new-instance p2, Lcom/foobnix/pdf/info/view/DragingPopup$9;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$9;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 373
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup;->popupView:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/R$id;->left:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 374
    new-instance p3, Lcom/foobnix/pdf/info/view/DragingPopup$10;

    invoke-direct {p3, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$10;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 411
    invoke-static {p2}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    .line 412
    invoke-static {p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    return-object p0
.end method
