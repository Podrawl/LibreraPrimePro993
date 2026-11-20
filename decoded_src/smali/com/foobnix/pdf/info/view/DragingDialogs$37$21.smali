.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$21;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4085
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 4087
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-nez p2, :cond_0

    .line 4089
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget p2, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput p2, p1, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 4090
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget p2, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput p2, p1, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 4092
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget p2, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput p2, p1, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 4093
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget p2, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput p2, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 4095
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->colorDayBg:I

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->ligtherColor(I)I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->colorDayForeground:I

    .line 4096
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->colorNigthBg:I

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->ligtherColor(I)I

    move-result p2

    iput p2, p1, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    :cond_0
    return-void
.end method
