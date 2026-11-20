.class Lcom/foobnix/ui2/fragment/PrefFragment2$23$4;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$23;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$23;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 888
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23$4;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 891
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isSystemThemeColor:Z

    .line 892
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v1, 0x2

    iput v1, p1, Lcom/foobnix/model/AppState;->appTheme:I

    .line 894
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput v0, p1, Lcom/foobnix/model/AppState;->contrastImage:I

    .line 895
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput v0, p1, Lcom/foobnix/model/AppState;->brigtnessImage:I

    .line 896
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    .line 897
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isEnableBCOptional1:Z

    .line 898
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/high16 v1, -0x1000000

    iput v1, p1, Lcom/foobnix/model/AppState;->tintColor:I

    .line 899
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    .line 901
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 902
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 904
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23$4;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$23;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$23;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    return v0
.end method
