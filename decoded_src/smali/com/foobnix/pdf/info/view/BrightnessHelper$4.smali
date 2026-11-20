.class Lcom/foobnix/pdf/info/view/BrightnessHelper$4;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/BrightnessHelper;->showBlueLigthDialogAndBrightness(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$isEnableBlueFilter:Landroid/widget/CheckBox;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$isEnableBlueFilter:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 205
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 206
    sget p1, Lcom/foobnix/pdf/info/R$string;->bluelight_filter:I

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 208
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_bluelight:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 210
    sget v1, Lcom/foobnix/pdf/info/R$id;->blueLightColor:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 211
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->getText1()Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    .line 212
    sget v2, Lcom/foobnix/model/AppState;->BLUE_FILTER_DEFAULT_COLOR:I

    const-string v4, "#FFDD00"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const/high16 v5, -0x10000

    const v6, -0xff0100

    filled-new-array {v2, v4, v5, v6}, [I

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors([I)V

    .line 213
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->blueLightColor:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 214
    new-instance v2, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$1;-><init>(Lcom/foobnix/pdf/info/view/BrightnessHelper$4;)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnColorChanged(Lcom/foobnix/StringResponse;)V

    .line 228
    sget v1, Lcom/foobnix/pdf/info/R$id;->blueLightAlpha:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/foobnix/pdf/info/view/CustomSeek;

    const/16 v2, 0x63

    .line 229
    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v4

    invoke-virtual {v1, v3, v2, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 230
    new-instance v2, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;

    invoke-direct {v2, p0, v1}, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;-><init>(Lcom/foobnix/pdf/info/view/BrightnessHelper$4;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 243
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 245
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 247
    sget p1, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v1, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$3;-><init>(Lcom/foobnix/pdf/info/view/BrightnessHelper$4;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 258
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 259
    new-instance v0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$4;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$4;-><init>(Lcom/foobnix/pdf/info/view/BrightnessHelper$4;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 266
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 267
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
