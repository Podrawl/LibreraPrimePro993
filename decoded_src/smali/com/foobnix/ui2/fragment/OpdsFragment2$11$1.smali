.class Lcom/foobnix/ui2/fragment/OpdsFragment2$11$1;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$11;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$11;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$11;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$11$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 339
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, "https://m.gutenberg.org/ebooks.opds/,Project Gutenberg,Free ebooks since 1971,assets://opds/opds.png;https://bookserver.archive.org/catalog/,Internet Archive,Internet Archive,assets://opds/opds.png;My:Awards,Top Books to Read, Complete award winners listing,assets://opds/rating.png;"

    iput-object v1, v0, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    .line 340
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$11$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$11;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return-void
.end method
