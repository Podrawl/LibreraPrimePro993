.class Lcom/foobnix/sys/VerticalModeController$11;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->onCloseActivityAdnShowInterstial()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 763
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$11;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 766
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 767
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$11;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {p1}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivity(Lorg/emdev/ui/actions/ActionEx;)V

    return-void
.end method
