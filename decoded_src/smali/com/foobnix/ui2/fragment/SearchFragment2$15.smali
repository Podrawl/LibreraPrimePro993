.class Lcom/foobnix/ui2/fragment/SearchFragment2$15;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 489
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$15;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 492
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$15;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-static {v0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$msortByPopup(Lcom/foobnix/ui2/fragment/SearchFragment2;Landroid/view/View;)V

    return-void
.end method
