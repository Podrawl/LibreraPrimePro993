.class Lcom/foobnix/pdf/info/view/CustomColorView$3;
.super Ljava/lang/Object;
.source "CustomColorView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/CustomColorView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomColorView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView$3;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView$3;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->-$$Nest$fgetonLongClickListener(Lcom/foobnix/pdf/info/view/CustomColorView;)Landroid/view/View$OnLongClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView$3;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->-$$Nest$fgetonLongClickListener(Lcom/foobnix/pdf/info/view/CustomColorView;)Landroid/view/View$OnLongClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
