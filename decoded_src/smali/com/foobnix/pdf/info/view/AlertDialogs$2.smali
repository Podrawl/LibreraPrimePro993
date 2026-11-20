.class Lcom/foobnix/pdf/info/view/AlertDialogs$2;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs;->openUrl(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/app/Activity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$2;->val$c:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$2;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 48
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$2;->val$c:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$2;->val$url:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/Urls;->open(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
