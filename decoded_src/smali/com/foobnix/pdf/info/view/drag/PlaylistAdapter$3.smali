.class Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;
.super Ljava/lang/Object;
.source "PlaylistAdapter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->onBindViewHolder(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

.field final synthetic val$holder:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;)V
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

    .line 101
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;->this$0:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;->val$holder:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 104
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 105
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;->this$0:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->-$$Nest$fgetmDragStartListener(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;)Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$3;->val$holder:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$ItemViewHolder;

    invoke-interface {p1, p2}, Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;->onStartDrag(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
