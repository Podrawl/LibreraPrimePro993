.class Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$saf:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V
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

    .line 464
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6;->val$saf:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onMenuItemClick$0(Ljava/lang/String;)V
    .locals 1

    .line 468
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 467
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6;->val$saf:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0, v1}, Lcom/foobnix/android/utils/StringDB;->delete(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    const/4 p1, 0x0

    return p1
.end method
