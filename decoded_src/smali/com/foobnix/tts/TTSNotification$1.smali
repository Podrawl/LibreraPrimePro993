.class Lcom/foobnix/tts/TTSNotification$1;
.super Ljava/lang/Object;
.source "TTSNotification.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/tts/TTSNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 68
    sget-object v0, Lcom/foobnix/tts/TTSNotification;->bookPath1:Ljava/lang/String;

    sget v1, Lcom/foobnix/tts/TTSNotification;->page1:I

    sget v2, Lcom/foobnix/tts/TTSNotification;->pageCount:I

    invoke-static {v0, v1, v2}, Lcom/foobnix/tts/TTSNotification;->show(Ljava/lang/String;II)V

    return-void
.end method
