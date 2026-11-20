.class Lcom/foobnix/pdf/info/DialogSpeedRead$11;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 318
    sget-object p2, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 319
    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$smreset()V

    .line 320
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
