.class Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;
.super Ljava/lang/Object;
.source "BookmarksAdapter2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->onBindViewHolder(Lcom/foobnix/ui2/adapter/BookmarksAdapter2$BookmarksViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

.field final synthetic val$item:Lcom/foobnix/model/AppBookmark;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/BookmarksAdapter2;Lcom/foobnix/model/AppBookmark;)V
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

    .line 58
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;->this$0:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;->val$item:Lcom/foobnix/model/AppBookmark;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 62
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;->this$0:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->-$$Nest$fgetonDeleteClickListener(Lcom/foobnix/ui2/adapter/BookmarksAdapter2;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2$1;->val$item:Lcom/foobnix/model/AppBookmark;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
