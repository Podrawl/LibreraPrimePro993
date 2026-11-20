.class Lcom/foobnix/pdf/info/wrapper/PopupHelper$1;
.super Ljava/lang/Object;
.source "PopupHelper.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/PopupHelper$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 0

    .line 83
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/PopupHelper$1;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/pdf/info/Urls;->openPdfPro(Landroid/content/Context;)V

    const/4 p1, 0x0

    return p1
.end method
