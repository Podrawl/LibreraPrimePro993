.class Lcom/foobnix/pdf/info/presentation/PathAdapter$2;
.super Ljava/lang/Object;
.source "PathAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/presentation/PathAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/presentation/PathAdapter;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/presentation/PathAdapter;Landroid/net/Uri;)V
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

    .line 69
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;->this$0:Lcom/foobnix/pdf/info/presentation/PathAdapter;

    iput-object p2, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 73
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;->this$0:Lcom/foobnix/pdf/info/presentation/PathAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/PathAdapter;->-$$Nest$fgetonDeleClick(Lcom/foobnix/pdf/info/presentation/PathAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 74
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;->this$0:Lcom/foobnix/pdf/info/presentation/PathAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/PathAdapter;->-$$Nest$fgetonDeleClick(Lcom/foobnix/pdf/info/presentation/PathAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/PathAdapter$2;->val$uri:Landroid/net/Uri;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
