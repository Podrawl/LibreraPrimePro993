.class public final synthetic Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/librera/LinkedJSONObject;


# direct methods
.method public synthetic constructor <init>(Lorg/librera/LinkedJSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda5;->f$0:Lorg/librera/LinkedJSONObject;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/foobnix/model/Tags2$$ExternalSyntheticLambda5;->f$0:Lorg/librera/LinkedJSONObject;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/HashSet;

    invoke-static {v0, p1, p2}, Lcom/foobnix/model/Tags2;->lambda$migration$5(Lorg/librera/LinkedJSONObject;Ljava/lang/String;Ljava/util/HashSet;)V

    return-void
.end method
