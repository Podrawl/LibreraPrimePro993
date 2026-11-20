.class public Lcom/foobnix/sys/TempHolder;
.super Ljava/lang/Object;
.source "TempHolder.java"


# static fields
.field public static final inst:Lcom/foobnix/sys/TempHolder;

.field public static volatile isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static volatile isConverting:Z

.field public static isRecordFrom:I

.field public static volatile isRecordTTS:Z

.field public static isRecordTo:I

.field public static volatile isSeaching:Z

.field public static volatile listHash:I

.field public static volatile listHashTemp:I

.field public static loadingTime:Ljava/lang/String;

.field public static final lock:Ljava/util/concurrent/locks/ReentrantLock;


# instance fields
.field public copyFromPath:Ljava/lang/String;

.field public currentTab:I

.field public documentTitleBarHeight:I

.field public forseAppLang:Z

.field public volatile lastRecycledDocument:J

.field public linkPage:I

.field public final loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public login:Ljava/lang/String;

.field public pageDelta:I

.field public password:Ljava/lang/String;

.field public textFromPage:I

.field public timerFinishTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 9
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 11
    new-instance v0, Lcom/foobnix/sys/TempHolder;

    invoke-direct {v0}, Lcom/foobnix/sys/TempHolder;-><init>()V

    sput-object v0, Lcom/foobnix/sys/TempHolder;->inst:Lcom/foobnix/sys/TempHolder;

    const/4 v0, 0x0

    .line 12
    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 25
    sput-boolean v0, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    .line 26
    sput-boolean v0, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    .line 27
    sput-boolean v0, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    const/4 v1, 0x1

    .line 29
    sput v1, Lcom/foobnix/sys/TempHolder;->isRecordFrom:I

    .line 30
    sput v1, Lcom/foobnix/sys/TempHolder;->isRecordTo:I

    .line 32
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v1, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/sys/TempHolder;->login:Ljava/lang/String;

    iput-object v0, p0, Lcom/foobnix/sys/TempHolder;->password:Ljava/lang/String;

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lcom/foobnix/sys/TempHolder;->linkPage:I

    .line 35
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    iget v0, v0, Lcom/foobnix/pdf/info/wrapper/UITab;->index:I

    iput v0, p0, Lcom/foobnix/sys/TempHolder;->currentTab:I

    const-wide/16 v0, 0x0

    .line 36
    iput-wide v0, p0, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    const/4 v2, 0x0

    .line 38
    iput v2, p0, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    .line 42
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v3, p0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 43
    iput-boolean v2, p0, Lcom/foobnix/sys/TempHolder;->forseAppLang:Z

    .line 45
    iput-wide v0, p0, Lcom/foobnix/sys/TempHolder;->lastRecycledDocument:J

    .line 47
    iput v2, p0, Lcom/foobnix/sys/TempHolder;->textFromPage:I

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    return-void
.end method

.method public static get()Lcom/foobnix/sys/TempHolder;
    .locals 1

    .line 55
    sget-object v0, Lcom/foobnix/sys/TempHolder;->inst:Lcom/foobnix/sys/TempHolder;

    return-object v0
.end method

.method public static isListHashChange()Z
    .locals 2

    .line 18
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    sget v1, Lcom/foobnix/sys/TempHolder;->listHashTemp:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 21
    :cond_0
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    sput v0, Lcom/foobnix/sys/TempHolder;->listHashTemp:I

    const/4 v0, 0x1

    return v0
.end method
