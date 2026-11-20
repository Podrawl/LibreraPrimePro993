.class Lcom/foobnix/pdf/search/view/CloseAppDialog$7$2;
.super Ljava/lang/Object;
.source "CloseAppDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/view/CloseAppDialog$7;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/view/CloseAppDialog$7;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7$2;->this$0:Lcom/foobnix/pdf/search/view/CloseAppDialog$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7$2;->this$0:Lcom/foobnix/pdf/search/view/CloseAppDialog$7;

    iget-object v0, v0, Lcom/foobnix/pdf/search/view/CloseAppDialog$7;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->closeApp(Landroid/content/Context;)V

    return-void
.end method
