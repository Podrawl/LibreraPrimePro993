.class public Lcom/foobnix/pdf/info/widget/StackGridWidgetService;
.super Landroid/widget/RemoteViewsService;
.source "StackGridWidgetService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Landroid/widget/RemoteViewsService;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetViewFactory(Landroid/content/Intent;)Landroid/widget/RemoteViewsService$RemoteViewsFactory;
    .locals 2

    .line 37
    new-instance v0, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/StackGridWidgetService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/widget/StackRemoteViewsFactory;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    return-object v0
.end method
