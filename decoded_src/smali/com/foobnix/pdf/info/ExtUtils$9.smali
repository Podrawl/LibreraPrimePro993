.class Lcom/foobnix/pdf/info/ExtUtils$9;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$percent:F

.field final synthetic val$playList:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 956
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$uri:Landroid/net/Uri;

    iput p3, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$percent:F

    iput-object p4, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$playList:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 958
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$uri:Landroid/net/Uri;

    iget v2, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$percent:F

    iget-object v3, p0, Lcom/foobnix/pdf/info/ExtUtils$9;->val$playList:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentInner(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    return-void
.end method
