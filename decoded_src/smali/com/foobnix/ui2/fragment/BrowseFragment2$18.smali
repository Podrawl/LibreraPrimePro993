.class Lcom/foobnix/ui2/fragment/BrowseFragment2$18;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->showPathHeader()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

.field final synthetic val$index:I

.field final synthetic val$prefix:Ljava/lang/String;

.field final synthetic val$split:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;I[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1240
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iput p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->val$index:I

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->val$split:[Ljava/lang/String;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->val$prefix:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1244
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 1245
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 1247
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    .line 1248
    :goto_0
    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->val$index:I

    const-string v2, "/"

    if-gt v0, v1, :cond_0

    .line 1249
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1250
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->val$split:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1252
    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1253
    const-string v0, "//"

    invoke-static {p1, v0, v2}, Lcom/foobnix/android/utils/TxtUtils;->replaceFirst(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->val$prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1255
    const-string v0, "://"

    const-string v1, ":/"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1256
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    .line 1257
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->isRestorePos:Z

    return-void
.end method
