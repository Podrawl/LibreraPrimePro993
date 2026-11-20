.class public Lcom/buzzingandroid/ui/HSVColorPickerDialog;
.super Landroid/app/AlertDialog;
.source "HSVColorPickerDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;
    }
.end annotation


# static fields
.field private static final BORDER_COLOR:I = -0x1000000

.field private static final BORDER_DP:I = 0x1

.field private static final CONTROL_SPACING_DP:I = 0x14

.field private static final PADDING_DP:I = 0x14

.field private static final SELECTED_COLOR_HEIGHT_DP:I = 0x32


# instance fields
.field private clickListener:Landroid/content/DialogInterface$OnClickListener;

.field private colorWheel:Lcom/buzzingandroid/ui/HSVColorWheel;

.field private final listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

.field private selectedColor:I

.field private selectedColorView:Landroid/widget/TextView;

.field private valueSlider:Lcom/buzzingandroid/ui/HSVValueSlider;


# direct methods
.method static bridge synthetic -$$Nest$fgetcolorWheel(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVColorWheel;
    .locals 0

    iget-object p0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->colorWheel:Lcom/buzzingandroid/ui/HSVColorWheel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistener(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;
    .locals 0

    iget-object p0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedColor(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)I
    .locals 0

    iget p0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedColorView(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvalueSlider(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;
    .locals 0

    iget-object p0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->valueSlider:Lcom/buzzingandroid/ui/HSVValueSlider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputselectedColor(Lcom/buzzingandroid/ui/HSVColorPickerDialog;I)V
    .locals 0

    iput p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V
    .locals 8

    .line 44
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 160
    new-instance v0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;

    invoke-direct {v0, p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)V

    iput-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 45
    iput p2, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColor:I

    .line 46
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->userColor:I

    if-nez v0, :cond_0

    const/high16 v0, -0x10000

    .line 47
    iput v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColor:I

    .line 49
    :cond_0
    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->listener:Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    .line 51
    new-instance p3, Lcom/buzzingandroid/ui/HSVColorWheel;

    invoke-direct {p3, p1}, Lcom/buzzingandroid/ui/HSVColorWheel;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->colorWheel:Lcom/buzzingandroid/ui/HSVColorWheel;

    .line 52
    new-instance p3, Lcom/buzzingandroid/ui/HSVValueSlider;

    invoke-direct {p3, p1}, Lcom/buzzingandroid/ui/HSVValueSlider;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->valueSlider:Lcom/buzzingandroid/ui/HSVValueSlider;

    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr p3, v0

    float-to-int v2, p3

    .line 54
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr p3, v0

    float-to-int p3, p3

    .line 55
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 59
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->colorWheel:Lcom/buzzingandroid/ui/HSVColorWheel;

    new-instance v3, Lcom/buzzingandroid/ui/HSVColorPickerDialog$1;

    invoke-direct {v3, p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$1;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)V

    invoke-virtual {v0, v3}, Lcom/buzzingandroid/ui/HSVColorWheel;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 65
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->colorWheel:Lcom/buzzingandroid/ui/HSVColorWheel;

    invoke-virtual {v0, p2}, Lcom/buzzingandroid/ui/HSVColorWheel;->setColor(I)V

    .line 67
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 69
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, -0x1000000

    .line 70
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 71
    invoke-virtual {v0, p3, p3, p3, p3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 73
    iget-object v4, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->valueSlider:Lcom/buzzingandroid/ui/HSVValueSlider;

    const/4 v5, 0x0

    invoke-virtual {v4, p2, v5}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 74
    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->valueSlider:Lcom/buzzingandroid/ui/HSVValueSlider;

    new-instance v4, Lcom/buzzingandroid/ui/HSVColorPickerDialog$2;

    invoke-direct {v4, p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$2;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)V

    invoke-virtual {p2, v4}, Lcom/buzzingandroid/ui/HSVValueSlider;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 82
    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->valueSlider:Lcom/buzzingandroid/ui/HSVValueSlider;

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 84
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {p2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 87
    invoke-virtual {p2, p3, p3, p3, p3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 89
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    .line 90
    iget v3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColor:I

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 91
    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    iget v3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColor:I

    invoke-static {v3}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 94
    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-virtual {p3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 97
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0xdc

    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v6

    const/16 v7, 0x28

    invoke-static {v7}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    invoke-direct {p3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x6

    .line 98
    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v6

    iput v6, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 99
    iput v4, p3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 101
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v5

    invoke-direct {v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 102
    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v4, 0x1

    .line 105
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    iget-object v4, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->colorWheel:Lcom/buzzingandroid/ui/HSVColorWheel;

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    invoke-virtual {v1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    invoke-virtual {v1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    new-instance v0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;

    invoke-direct {v0, p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)V

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->selectedColorView:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const/high16 p2, 0x1040000

    .line 154
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, -0x2

    invoke-virtual {p0, v0, p2, p3}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const p2, 0x104000a

    .line 155
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p0, v3, p1, p2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    move v3, v2

    move v4, v2

    move v5, v2

    move-object v0, p0

    .line 157
    invoke-virtual/range {v0 .. v5}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->setView(Landroid/view/View;IIII)V

    return-void
.end method


# virtual methods
.method public setNoColorButton(I)V
    .locals 2

    .line 193
    invoke-virtual {p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x3

    invoke-virtual {p0, v1, p1, v0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
