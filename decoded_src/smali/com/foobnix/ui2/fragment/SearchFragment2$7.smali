.class Lcom/foobnix/ui2/fragment/SearchFragment2$7;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$7;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 247
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2$7;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$7;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    sget-object v1, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->AUTHOR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-static {v0, v1, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$monMetaInfoClick(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
