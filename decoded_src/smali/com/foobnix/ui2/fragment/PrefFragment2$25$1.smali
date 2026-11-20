.class Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$25;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$25;

.field final synthetic val$number:F


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$25;F)V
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

    .line 1044
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$25;

    iput p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;->val$number:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 1049
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;->val$number:F

    iput v0, p1, Lcom/foobnix/pdf/info/model/BookCSS;->appFontScale:F

    .line 1051
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$25;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$25;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    const/4 p1, 0x0

    return p1
.end method
