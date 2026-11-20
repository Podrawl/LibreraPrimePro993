.class Lcom/foobnix/ui2/fragment/OpdsFragment2$13;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2;->onClickLink(Lcom/foobnix/opds/Link;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field bookPath:Ljava/lang/String;

.field final synthetic this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

.field final synthetic val$link:Lcom/foobnix/opds/Link;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;Lcom/foobnix/opds/Link;)V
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

    .line 563
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->val$link:Lcom/foobnix/opds/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 569
    new-instance v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$13;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 688
    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->execute([Ljava/lang/Object;)V

    return-void
.end method
