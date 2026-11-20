.class Lcom/foobnix/pdf/info/view/CustomSeek$6;
.super Ljava/lang/Object;
.source "CustomSeek.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomSeek;->addMyPopupMenu(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$menu:Lcom/foobnix/pdf/info/view/MyPopupMenu;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/MyPopupMenu;)V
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

    .line 264
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek$6;->val$menu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 268
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$6;->val$menu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
