.class Lcom/foobnix/LibreraApp$2;
.super Ljava/lang/Object;
.source "LibreraApp.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/LibreraApp;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/LibreraApp;


# direct methods
.method constructor <init>(Lcom/foobnix/LibreraApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/foobnix/LibreraApp$2;->this$0:Lcom/foobnix/LibreraApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    const/4 p1, 0x0

    .line 140
    new-array v0, p1, [Ljava/lang/Object;

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/LOG;->uncaughtException(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 142
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 143
    const-string v0, "android.intent.category.HOME"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x10008000

    .line 144
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 145
    iget-object v0, p0, Lcom/foobnix/LibreraApp$2;->this$0:Lcom/foobnix/LibreraApp;

    invoke-virtual {v0, p2}, Lcom/foobnix/LibreraApp;->startActivity(Landroid/content/Intent;)V

    .line 147
    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    return-void
.end method
