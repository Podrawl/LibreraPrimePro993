.class Lcom/foobnix/pdf/info/view/CustomSeek$1;
.super Ljava/lang/Object;
.source "CustomSeek.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomSeek;->initWith(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$1;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 50
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$1;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek$1;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->-$$Nest$fgettitleText(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
