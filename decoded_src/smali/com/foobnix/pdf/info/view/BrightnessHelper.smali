.class public Lcom/foobnix/pdf/info/view/BrightnessHelper;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"


# static fields
.field public static final BRIGHTNESS_WIDTH:I

.field static currentPercent:F


# instance fields
.field MAX:I

.field MIN:I

.field isMovementStart:Z

.field lastPercent:F

.field private x:F

.field private y:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_50:I

    sput v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->BRIGHTNESS_WIDTH:I

    const/4 v0, 0x0

    .line 39
    sput v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->currentPercent:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->lastPercent:F

    const/16 p1, 0xbb8

    .line 41
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->MAX:I

    const/16 p1, 0x1f4

    .line 42
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->MIN:I

    .line 48
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->updateCurrentValue()V

    return-void
.end method

.method public static appBrightness()I
    .locals 1

    .line 327
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appBrightness:I

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appBrightnessNight:I

    return v0
.end method

.method public static appBrightness(I)V
    .locals 1

    .line 331
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    .line 332
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p0, v0, Lcom/foobnix/model/AppState;->appBrightness:I

    return-void

    .line 334
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p0, v0, Lcom/foobnix/model/AppState;->appBrightnessNight:I

    return-void
.end method

.method public static applyBrigtness(Landroid/app/Activity;)V
    .locals 6

    .line 53
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result v0

    .line 55
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, -0x3e8

    if-ne v0, v2, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    const v2, 0x3c23d70a    # 0.01f

    if-nez v0, :cond_2

    .line 62
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAllowMinBrigthness:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    int-to-float v0, v0

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    .line 69
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 72
    :goto_0
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_3

    .line 73
    const-string v2, "applyBrigtness"

    invoke-virtual {p0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 74
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 75
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void

    .line 77
    :cond_3
    const-string p0, "applyBrigtness not need"

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 80
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static blueLightAlpha()I
    .locals 1

    .line 352
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->blueLightAlpha:I

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->blueLightAlphaNight:I

    return v0
.end method

.method public static blueLightAlpha(I)V
    .locals 1

    .line 356
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    .line 357
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p0, v0, Lcom/foobnix/model/AppState;->blueLightAlpha:I

    return-void

    .line 359
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p0, v0, Lcom/foobnix/model/AppState;->blueLightAlphaNight:I

    return-void
.end method

.method public static getSystemBrigtnessInt(Landroid/app/Activity;)I
    .locals 3

    .line 86
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "screen_brightness"

    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0

    const/16 v0, 0xff

    if-le p0, v0, :cond_0

    move p0, v0

    :cond_0
    mul-int/lit8 v1, p0, 0x64

    .line 92
    div-int/2addr v1, v0

    .line 93
    const-string v0, "getSystemBrigtnessInt"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 97
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/16 p0, 0x32

    return p0
.end method

.method public static isEnableBlueFilter(Z)V
    .locals 1

    .line 343
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    .line 344
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/foobnix/model/AppState;->isEnableBlueFilter:Z

    return-void

    .line 346
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/foobnix/model/AppState;->isEnableBlueFilterNight:Z

    return-void
.end method

.method public static isEnableBlueFilter()Z
    .locals 1

    .line 339
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableBlueFilter:Z

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableBlueFilterNight:Z

    return v0
.end method

.method public static declared-synchronized onMessegeBrightness(Landroid/os/Handler;Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 5

    const-class v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;

    monitor-enter v0

    .line 103
    :try_start_0
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;->getValue()I

    move-result p1

    const/4 v1, 0x0

    .line 104
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v2, 0x0

    .line 105
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 106
    new-instance v2, Lcom/foobnix/pdf/info/view/BrightnessHelper$1;

    invoke-direct {v2, p2}, Lcom/foobnix/pdf/info/view/BrightnessHelper$1;-><init>(Landroid/widget/TextView;)V

    const-wide/16 v3, 0x7d0

    invoke-virtual {p0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 114
    new-instance v2, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;

    invoke-direct {v2, p0, p2, p3}, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;-><init>(Landroid/os/Handler;Landroid/widget/TextView;Landroid/view/View;)V

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p0, -0x3e8

    if-ne p1, p0, :cond_0

    .line 135
    invoke-static {v1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter(Z)V

    .line 138
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness(I)V

    .line 139
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->system_brightness:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    if-gez p1, :cond_1

    const/4 p0, 0x1

    .line 142
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter(Z)V

    .line 143
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha(I)V

    .line 144
    invoke-static {v1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness(I)V

    .line 146
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->brightness:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "%"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 148
    :cond_1
    invoke-static {v1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter(Z)V

    .line 150
    invoke-static {p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness(I)V

    .line 152
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->brightness:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "%"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    :goto_0
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->applyBrigtness(Landroid/app/Activity;)V

    .line 156
    invoke-static {p3}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->updateOverlay(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static showBlueLigthDialogAndBrightness(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 6

    .line 185
    sget v0, Lcom/foobnix/pdf/info/R$id;->isEnableBlueFilter:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 186
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 187
    new-instance v1, Lcom/foobnix/pdf/info/view/BrightnessHelper$3;

    invoke-direct {v1, p2}, Lcom/foobnix/pdf/info/view/BrightnessHelper$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 198
    sget v1, Lcom/foobnix/pdf/info/R$id;->onBlueFilter:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 199
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 200
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 201
    new-instance v2, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    invoke-direct {v2, p0, p2, v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    sget p2, Lcom/foobnix/pdf/info/R$id;->autoSettings:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    .line 274
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->getSystemBrigtnessInt(Landroid/app/Activity;)I

    move-result p0

    .line 276
    sget v1, Lcom/foobnix/pdf/info/R$id;->customBrightness:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 279
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result v1

    const/16 v2, -0x3e8

    if-ne v1, v2, :cond_2

    move v1, p0

    goto :goto_2

    .line 282
    :cond_2
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v1

    mul-int/lit8 v1, v1, -0x1

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result v1

    :goto_2
    const/16 v4, -0x64

    const/16 v5, 0x64

    .line 285
    invoke-virtual {p1, v4, v5, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 287
    new-instance v1, Lcom/foobnix/pdf/info/view/BrightnessHelper$5;

    invoke-direct {v1, p1, v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper$5;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;Landroid/widget/CheckBox;)V

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 299
    new-instance v1, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;

    invoke-direct {v1, p1, p0, v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;ILandroid/widget/CheckBox;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 320
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 321
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v2, :cond_4

    move p0, v0

    goto :goto_3

    :cond_4
    move p0, v3

    :goto_3
    invoke-virtual {p2, p0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 322
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result p0

    if-eq p0, v2, :cond_5

    move v3, v0

    :cond_5
    invoke-virtual {p1, v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->setEnabled(Z)V

    return-void
.end method

.method public static updateOverlay(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 164
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 165
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 168
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAllowMinBrigthness:Z

    if-eqz v0, :cond_1

    .line 169
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v0

    const/16 v1, 0xc8

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_0

    .line 171
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v0

    const/16 v1, 0xa0

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 175
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "blueLightAlpha-value"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 177
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->blueLightColor:I

    invoke-static {v1, v0}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void

    :cond_2
    const/16 v0, 0x8

    .line 179
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public getMinMaxValue(F)F
    .locals 2

    const/high16 v0, 0x42c80000    # 100.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, -0x3d380000    # -100.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    return v0

    :cond_1
    return p1
.end method

.method public onActionMove(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 394
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBrightnessEnable:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 398
    :cond_0
    iget v0, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    .line 399
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 400
    iget v2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 402
    iget-boolean v3, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isMovementStart:Z

    if-nez v3, :cond_1

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_25:I

    int-to-float v3, v3

    cmpl-float v3, v1, v3

    if-lez v3, :cond_4

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    const/4 v3, 0x1

    if-ne p1, v3, :cond_4

    iget p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->x:F

    sget v4, Lcom/foobnix/pdf/info/view/BrightnessHelper;->BRIGHTNESS_WIDTH:I

    int-to-float v4, v4

    cmpg-float p1, p1, v4

    if-gez p1, :cond_4

    cmpl-float p1, v1, v2

    if-lez p1, :cond_4

    .line 403
    iput-boolean v3, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isMovementStart:Z

    .line 405
    iget p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->y:F

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    int-to-float v1, v1

    cmpg-float p1, p1, v1

    const/high16 v1, 0x42c80000    # 100.0f

    if-ltz p1, :cond_3

    iget p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->y:F

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v2

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    mul-float/2addr v0, v1

    .line 408
    iget p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->MAX:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->lastPercent:F

    goto :goto_1

    :cond_3
    :goto_0
    mul-float/2addr v0, v1

    .line 406
    iget p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->MIN:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->lastPercent:F

    .line 411
    :goto_1
    iget p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->lastPercent:F

    sget v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->currentPercent:F

    add-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->getMinMaxValue(F)F

    move-result p1

    .line 412
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;

    float-to-int p1, p1

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 414
    :cond_4
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isMovementStart:Z

    return p1
.end method

.method public onActionUp()V
    .locals 0

    return-void
.end method

.method public onActoinDown(FF)V
    .locals 0

    .line 373
    iput p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->x:F

    .line 374
    iput p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->y:F

    const/4 p1, 0x0

    .line 375
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isMovementStart:Z

    .line 376
    sget p1, Lcom/foobnix/pdf/info/view/BrightnessHelper;->currentPercent:F

    iget p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->lastPercent:F

    add-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->getMinMaxValue(F)F

    move-result p1

    sput p1, Lcom/foobnix/pdf/info/view/BrightnessHelper;->currentPercent:F

    return-void
.end method

.method public updateCurrentValue()V
    .locals 2

    .line 365
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 366
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    sput v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->currentPercent:F

    return-void

    .line 368
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result v0

    const/16 v1, -0x3e8

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->appBrightness()I

    move-result v0

    int-to-float v0, v0

    :goto_0
    sput v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->currentPercent:F

    return-void
.end method
