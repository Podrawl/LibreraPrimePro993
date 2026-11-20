.class Ltest/TestActivity$1;
.super Ljava/lang/Object;
.source "TestActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltest/TestActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltest/TestActivity;


# direct methods
.method constructor <init>(Ltest/TestActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 46
    iput-object p1, p0, Ltest/TestActivity$1;->this$0:Ltest/TestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 49
    iget-object v0, p0, Ltest/TestActivity$1;->this$0:Ltest/TestActivity;

    invoke-static {v0}, Ltest/TestActivity;->-$$Nest$fgetmThread(Ltest/TestActivity;)Ltest/TestActivity$DrawingThread;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1, v1}, Ltest/TestActivity$DrawingThread;->addItem(II)V

    .line 50
    iget-object v0, p0, Ltest/TestActivity$1;->this$0:Ltest/TestActivity;

    invoke-static {v0}, Ltest/TestActivity;->-$$Nest$fgetmThread(Ltest/TestActivity;)Ltest/TestActivity$DrawingThread;

    move-result-object v0

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1, v1}, Ltest/TestActivity$DrawingThread;->addItem(II)V

    return-void
.end method
