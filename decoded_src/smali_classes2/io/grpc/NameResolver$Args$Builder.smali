.class public final Lio/grpc/NameResolver$Args$Builder;
.super Ljava/lang/Object;
.source "NameResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/grpc/NameResolver$Args;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private channelLogger:Lio/grpc/ChannelLogger;

.field private customArgs:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lio/grpc/NameResolver$Args$Key<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private defaultPort:Ljava/lang/Integer;

.field private executor:Ljava/util/concurrent/Executor;

.field private metricRecorder:Lio/grpc/MetricRecorder;

.field private overrideAuthority:Ljava/lang/String;

.field private proxyDetector:Lio/grpc/ProxyDetector;

.field private scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

.field private serviceConfigParser:Lio/grpc/NameResolver$ServiceConfigParser;

.field private syncContext:Lio/grpc/SynchronizationContext;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 508
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/grpc/NameResolver$Args$Builder;)Ljava/lang/Integer;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->defaultPort:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic access$100(Lio/grpc/NameResolver$Args$Builder;)Lio/grpc/ProxyDetector;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->proxyDetector:Lio/grpc/ProxyDetector;

    return-object p0
.end method

.method static synthetic access$200(Lio/grpc/NameResolver$Args$Builder;)Lio/grpc/SynchronizationContext;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->syncContext:Lio/grpc/SynchronizationContext;

    return-object p0
.end method

.method static synthetic access$300(Lio/grpc/NameResolver$Args$Builder;)Lio/grpc/NameResolver$ServiceConfigParser;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->serviceConfigParser:Lio/grpc/NameResolver$ServiceConfigParser;

    return-object p0
.end method

.method static synthetic access$400(Lio/grpc/NameResolver$Args$Builder;)Ljava/util/concurrent/ScheduledExecutorService;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method static synthetic access$500(Lio/grpc/NameResolver$Args$Builder;)Lio/grpc/ChannelLogger;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->channelLogger:Lio/grpc/ChannelLogger;

    return-object p0
.end method

.method static synthetic access$600(Lio/grpc/NameResolver$Args$Builder;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$700(Lio/grpc/NameResolver$Args$Builder;)Ljava/lang/String;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->overrideAuthority:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lio/grpc/NameResolver$Args$Builder;)Lio/grpc/MetricRecorder;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->metricRecorder:Lio/grpc/MetricRecorder;

    return-object p0
.end method

.method static synthetic access$900(Lio/grpc/NameResolver$Args$Builder;)Ljava/util/IdentityHashMap;
    .locals 0

    .line 496
    iget-object p0, p0, Lio/grpc/NameResolver$Args$Builder;->customArgs:Ljava/util/IdentityHashMap;

    return-object p0
.end method

.method static synthetic access$902(Lio/grpc/NameResolver$Args$Builder;Ljava/util/IdentityHashMap;)Ljava/util/IdentityHashMap;
    .locals 0

    .line 496
    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->customArgs:Ljava/util/IdentityHashMap;

    return-object p1
.end method


# virtual methods
.method public build()Lio/grpc/NameResolver$Args;
    .locals 2

    .line 618
    new-instance v0, Lio/grpc/NameResolver$Args;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/grpc/NameResolver$Args;-><init>(Lio/grpc/NameResolver$Args$Builder;Lio/grpc/NameResolver$1;)V

    return-object v0
.end method

.method public setArg(Lio/grpc/NameResolver$Args$Key;Ljava/lang/Object;)Lio/grpc/NameResolver$Args$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/grpc/NameResolver$Args$Key<",
            "TT;>;TT;)",
            "Lio/grpc/NameResolver$Args$Builder;"
        }
    .end annotation

    .line 595
    const-string v0, "key"

    invoke-static {p1, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    const-string v0, "value"

    invoke-static {p2, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    iget-object v0, p0, Lio/grpc/NameResolver$Args$Builder;->customArgs:Ljava/util/IdentityHashMap;

    if-nez v0, :cond_0

    .line 598
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lio/grpc/NameResolver$Args$Builder;->customArgs:Ljava/util/IdentityHashMap;

    .line 600
    :cond_0
    iget-object v0, p0, Lio/grpc/NameResolver$Args$Builder;->customArgs:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setChannelLogger(Lio/grpc/ChannelLogger;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 568
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/grpc/ChannelLogger;

    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->channelLogger:Lio/grpc/ChannelLogger;

    return-object p0
.end method

.method public setDefaultPort(I)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 517
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->defaultPort:Ljava/lang/Integer;

    return-object p0
.end method

.method public setMetricRecorder(Lio/grpc/MetricRecorder;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 608
    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->metricRecorder:Lio/grpc/MetricRecorder;

    return-object p0
.end method

.method public setOffloadExecutor(Ljava/util/concurrent/Executor;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 578
    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->executor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public setOverrideAuthority(Ljava/lang/String;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 589
    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->overrideAuthority:Ljava/lang/String;

    return-object p0
.end method

.method public setProxyDetector(Lio/grpc/ProxyDetector;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 527
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/grpc/ProxyDetector;

    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->proxyDetector:Lio/grpc/ProxyDetector;

    return-object p0
.end method

.method public setScheduledExecutorService(Ljava/util/concurrent/ScheduledExecutorService;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 547
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ScheduledExecutorService;

    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method public setServiceConfigParser(Lio/grpc/NameResolver$ServiceConfigParser;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 557
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/grpc/NameResolver$ServiceConfigParser;

    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->serviceConfigParser:Lio/grpc/NameResolver$ServiceConfigParser;

    return-object p0
.end method

.method public setSynchronizationContext(Lio/grpc/SynchronizationContext;)Lio/grpc/NameResolver$Args$Builder;
    .locals 0

    .line 537
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/grpc/SynchronizationContext;

    iput-object p1, p0, Lio/grpc/NameResolver$Args$Builder;->syncContext:Lio/grpc/SynchronizationContext;

    return-object p0
.end method
