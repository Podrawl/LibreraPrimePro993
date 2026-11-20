.class Lcom/foobnix/ui2/fragment/OpdsFragment2$8$1;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$8;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 285
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$8;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 290
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$8;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
