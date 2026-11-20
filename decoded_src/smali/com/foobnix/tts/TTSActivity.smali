.class public Lcom/foobnix/tts/TTSActivity;
.super Landroid/app/Activity;
.source "TTSActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-static {p1}, Lcom/foobnix/ui2/MyContextWrapper;->wrap(Landroid/content/Context;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 13
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 14
    invoke-static {}, Lcom/foobnix/tts/TTSService;->playLastBook()V

    .line 15
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSActivity;->finish()V

    return-void
.end method
