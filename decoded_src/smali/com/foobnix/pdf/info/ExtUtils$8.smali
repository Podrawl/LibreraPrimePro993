.class Lcom/foobnix/pdf/info/ExtUtils$8;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z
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

    .line 939
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$8;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 941
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$8;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/pdf/info/IMG;->resumeRequests(Landroid/content/Context;)V

    return-void
.end method
