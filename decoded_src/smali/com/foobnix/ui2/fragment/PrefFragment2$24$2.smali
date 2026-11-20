.class Lcom/foobnix/ui2/fragment/PrefFragment2$24$2;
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

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$24;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1012
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$2;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$2;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 1016
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$2;->val$code:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->appLang:Ljava/lang/String;

    .line 1017
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$2;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$24;->val$hypenLang:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1018
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$24$2;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$24;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$24;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    const/4 p1, 0x0

    return p1
.end method
