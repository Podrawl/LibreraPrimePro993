.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$42;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

.field final synthetic val$currentPosistion:Z


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;Z)V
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

    .line 1925
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$42;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iput-boolean p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$42;->val$currentPosistion:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1929
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$42;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onRotateScreen()V

    .line 1930
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$42;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-boolean p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$42;->val$currentPosistion:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->isInitPosistion:Ljava/lang/Boolean;

    return-void
.end method
