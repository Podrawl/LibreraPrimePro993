.class Lcom/foobnix/pdf/info/presentation/BrowserAdapter$1;
.super Ljava/lang/Object;
.source "BrowserAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/presentation/BrowserAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 193
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 197
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BrowserAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->-$$Nest$fgetonMenuPressed(Lcom/foobnix/pdf/info/presentation/BrowserAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method
