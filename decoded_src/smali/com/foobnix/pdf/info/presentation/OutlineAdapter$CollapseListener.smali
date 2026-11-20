.class final Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;
.super Ljava/lang/Object;
.source "OutlineAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/presentation/OutlineAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CollapseListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;


# direct methods
.method private constructor <init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;Lcom/foobnix/pdf/info/presentation/OutlineAdapter-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;-><init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 216
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->-$$Nest$fputcurrentId(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;I)V

    .line 217
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 218
    iget-object v1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-virtual {v1, v0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int v0, v0

    .line 219
    iget-object v1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-static {v1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->-$$Nest$fgetstates(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    move-result-object v1

    aget-object v1, v1, v0

    sget-object v2, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->EXPANDED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->COLLAPSED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;->EXPANDED:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    .line 220
    :goto_0
    iget-object v2, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-static {v2}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->-$$Nest$fgetstates(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)[Lcom/foobnix/pdf/info/presentation/OutlineAdapter$OutlineItemState;

    move-result-object v2

    aput-object v1, v2, v0

    .line 222
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->rebuild()V

    .line 224
    new-instance v0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener$1;-><init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
