.class Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;
.super Ljava/lang/Object;
.source "KeyCodeDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/KeyCodeDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/KeyCodeDialog;

.field final synthetic val$keyNext:Landroid/widget/EditText;

.field final synthetic val$keyPrev:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;->this$0:Lcom/foobnix/pdf/info/view/KeyCodeDialog;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;->val$keyNext:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;->val$keyPrev:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 75
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/model/AppState;->NEXT_KEYS:Ljava/util/List;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->nextKeys:Ljava/util/List;

    .line 76
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/model/AppState;->PREV_KEYS:Ljava/util/List;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->prevKeys:Ljava/util/List;

    .line 77
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;->this$0:Lcom/foobnix/pdf/info/view/KeyCodeDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;->val$keyNext:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/KeyCodeDialog$4;->val$keyPrev:Landroid/widget/EditText;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/KeyCodeDialog;->-$$Nest$minit(Lcom/foobnix/pdf/info/view/KeyCodeDialog;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method
