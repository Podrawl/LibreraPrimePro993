.class Lcom/foobnix/pdf/info/FontExtractor$2;
.super Ljava/lang/Object;
.source "FontExtractor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/FontExtractor;->showDownloadFontsDialog(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$label1:Landroid/view/View;

.field final synthetic val$label2:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/foobnix/pdf/info/FontExtractor$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/FontExtractor$2;->val$label1:Landroid/view/View;

    iput-object p3, p0, Lcom/foobnix/pdf/info/FontExtractor$2;->val$label2:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 178
    new-instance v0, Lcom/foobnix/pdf/info/FontExtractor$2$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/FontExtractor$2$1;-><init>(Lcom/foobnix/pdf/info/FontExtractor$2;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 258
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/FontExtractor$2$1;->execute([Ljava/lang/Object;)V

    return-void
.end method
