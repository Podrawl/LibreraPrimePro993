.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$4;
.super Landroid/os/Handler;
.source "MultyDocSearchDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->getDialogView(Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;


# direct methods
.method constructor <init>(Landroid/os/Looper;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0

    .line 165
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$4;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 168
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$4;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    return-void
.end method
