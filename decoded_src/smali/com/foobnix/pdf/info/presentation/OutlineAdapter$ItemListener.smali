.class Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;
.super Ljava/lang/Object;
.source "OutlineAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/presentation/OutlineAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ItemListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 238
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 239
    instance-of v1, v0, Landroid/widget/ListView;

    if-eqz v1, :cond_0

    .line 240
    move-object v3, v0

    check-cast v3, Landroid/widget/ListView;

    .line 241
    invoke-virtual {v3}, Landroid/widget/ListView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 243
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const-wide/16 v6, 0x0

    move-object v4, p1

    .line 244
    invoke-interface/range {v2 .. v7}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 245
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$ItemListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-virtual {p1, v5}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItemId(I)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->-$$Nest$fputcurrentId(Lcom/foobnix/pdf/info/presentation/OutlineAdapter;I)V

    .line 246
    invoke-virtual {v3}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->notifyDataSetChanged()V

    return-void

    :cond_0
    move-object v4, p1

    .line 238
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_1
    return-void
.end method
