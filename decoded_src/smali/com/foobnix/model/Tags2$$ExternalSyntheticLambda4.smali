.class public final synthetic Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;->f$0:Ljava/util/Map;

    iput-object p2, p0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;->f$0:Ljava/util/Map;

    iget-object v1, p0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/foobnix/model/Tags2;->lambda$migration$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
