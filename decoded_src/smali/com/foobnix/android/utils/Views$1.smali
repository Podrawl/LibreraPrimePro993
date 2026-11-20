.class Lcom/foobnix/android/utils/Views$1;
.super Ljava/lang/Object;
.source "Views.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/android/utils/Views;->showHelpToastUnsafe(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/foobnix/android/utils/Views$1;->val$anchor:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/foobnix/android/utils/Views$1;->val$anchor:Landroid/widget/ImageView;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
