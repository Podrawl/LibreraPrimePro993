.class Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->onResultRecive(Lcom/foobnix/opds/Entry;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$5;

.field final synthetic val$result:Lcom/foobnix/opds/Entry;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$5;Lcom/foobnix/opds/Entry;)V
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

    .line 233
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$5;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;->val$result:Lcom/foobnix/opds/Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 237
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;->val$result:Lcom/foobnix/opds/Entry;

    iget-object v2, v2, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    .line 238
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    const-string v1, "/"

    iput-object v1, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    .line 239
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return-void
.end method
