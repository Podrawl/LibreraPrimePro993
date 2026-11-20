.class public final synthetic Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/tts/TTSService;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/tts/TTSService;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/tts/TTSService;

    iput p2, p0, Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/tts/TTSService;

    iget v1, p0, Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1}, Lcom/foobnix/tts/TTSService;->$r8$lambda$Kht3jouCVLrulUoZmNDI72O0QqY(Lcom/foobnix/tts/TTSService;I)V

    return-void
.end method
