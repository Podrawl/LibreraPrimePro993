.class Lcom/foobnix/pdf/search/view/CloseAppDialog$3;
.super Ljava/lang/Object;
.source "CloseAppDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/view/CloseAppDialog;->show(Landroid/content/Context;Ljava/lang/Runnable;)V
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

    .line 88
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$3;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 92
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/CloseAppDialog$3;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/pdf/info/Urls;->rateIT(Landroid/content/Context;)V

    return-void
.end method
