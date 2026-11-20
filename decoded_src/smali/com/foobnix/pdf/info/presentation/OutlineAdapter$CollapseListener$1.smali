.class Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener$1;
.super Ljava/lang/Object;
.source "OutlineAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener$1;->this$1:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener$1;->this$1:Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;

    iget-object v0, v0, Lcom/foobnix/pdf/info/presentation/OutlineAdapter$CollapseListener;->this$0:Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->notifyDataSetChanged()V

    return-void
.end method
