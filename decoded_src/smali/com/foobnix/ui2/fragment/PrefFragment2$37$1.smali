.class Lcom/foobnix/ui2/fragment/PrefFragment2$37$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$37;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$37;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$37;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1320
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$37;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1323
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$37;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$37;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onScan()V

    return-void
.end method
