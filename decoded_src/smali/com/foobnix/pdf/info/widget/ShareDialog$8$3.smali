.class Lcom/foobnix/pdf/info/widget/ShareDialog$8$3;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog$8;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$8;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ShareDialog$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 652
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8$3;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 655
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8$3;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$8;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$8$3;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$8;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/ShareDialog$8;->val$file:Ljava/io/File;

    .line 656
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/Clouds;->oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/Clouds;->syncronizeAdd(Landroid/app/Activity;Ljava/io/File;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    return-void
.end method
