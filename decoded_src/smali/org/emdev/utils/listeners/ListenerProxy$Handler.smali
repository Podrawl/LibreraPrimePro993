.class Lorg/emdev/utils/listeners/ListenerProxy$Handler;
.super Ljava/lang/Object;
.source "ListenerProxy.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/emdev/utils/listeners/ListenerProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Handler"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/emdev/utils/listeners/ListenerProxy;


# direct methods
.method private constructor <init>(Lorg/emdev/utils/listeners/ListenerProxy;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lorg/emdev/utils/listeners/ListenerProxy$Handler;->this$0:Lorg/emdev/utils/listeners/ListenerProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/emdev/utils/listeners/ListenerProxy;Lorg/emdev/utils/listeners/ListenerProxy-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/emdev/utils/listeners/ListenerProxy$Handler;-><init>(Lorg/emdev/utils/listeners/ListenerProxy;)V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 164
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p1

    .line 165
    iget-object v0, p0, Lorg/emdev/utils/listeners/ListenerProxy$Handler;->this$0:Lorg/emdev/utils/listeners/ListenerProxy;

    invoke-static {v0}, Lorg/emdev/utils/listeners/ListenerProxy;->-$$Nest$fgetrealListeners(Lorg/emdev/utils/listeners/ListenerProxy;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 167
    invoke-static {p1}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 168
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 169
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
