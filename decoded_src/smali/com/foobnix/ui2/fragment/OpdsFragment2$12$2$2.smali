.class Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$2;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 410
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$2;->this$2:Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 414
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string v0, "SOCKS"

    iput-object v0, p1, Lcom/foobnix/model/AppState;->proxyType:Ljava/lang/String;

    .line 415
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$2;->this$2:Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;->val$proxyType:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->proxyType:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
