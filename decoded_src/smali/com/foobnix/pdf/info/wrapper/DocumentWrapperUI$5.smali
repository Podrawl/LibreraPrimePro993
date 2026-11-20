.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$5;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$5;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 140
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$5;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->-$$Nest$mcloseDialogs(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)Z

    .line 141
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$5;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->closeAndRunList()V

    return-void
.end method
