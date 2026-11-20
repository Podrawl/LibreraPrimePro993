.class Lcom/foobnix/ui2/fragment/OpdsFragment2$14;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2;->populateDataInUI(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 824
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 828
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->popStack()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    return-void
.end method
