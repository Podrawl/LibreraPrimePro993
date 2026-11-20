.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$refresh:Ljava/lang/Runnable;

.field final synthetic val$update:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;->val$update:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 314
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;->val$update:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 315
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;->val$refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 316
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
