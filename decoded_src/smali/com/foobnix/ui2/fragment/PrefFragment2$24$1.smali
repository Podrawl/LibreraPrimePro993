.class Lcom/foobnix/ui2/fragment/PrefFragment2$24$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$24;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$24;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 986
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 990
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$24;->val$hypenLang:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 991
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/model/AppState;->MY_SYSTEM_LANG:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->appLang:Ljava/lang/String;

    .line 993
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/sys/TempHolder;->forseAppLang:Z

    .line 994
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$24;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/ui2/MyContextWrapper;->wrap(Landroid/content/Context;)Landroid/content/ContextWrapper;

    .line 995
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$24;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    const/4 p1, 0x0

    return p1
.end method
