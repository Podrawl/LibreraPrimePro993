.class Lcom/foobnix/ui2/MainTabs2$3;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/MainTabs2;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/MainTabs2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/MainTabs2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 362
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$3;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 365
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$3;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/Dialogs;->showSyncLOGDialog(Landroid/app/Activity;)V

    return-void
.end method
