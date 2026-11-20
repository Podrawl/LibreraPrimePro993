.class Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;
.super Ljava/lang/Object;
.source "PlaylistAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

.field final synthetic val$item:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Ljava/lang/String;)V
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

    .line 72
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;->this$0:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;->val$item:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 74
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;->this$0:Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->-$$Nest$fgetmDragStartListener(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;)Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter$2;->val$item:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;->onItemLongClick(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
