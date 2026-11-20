.class Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$4;
.super Ljava/lang/Object;
.source "ListBoxHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showEditDeleteDialog(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/util/List;Ljava/util/List;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 152
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$4;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 154
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$4;->val$editText:Landroid/widget/EditText;

    invoke-static {p2}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 155
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
