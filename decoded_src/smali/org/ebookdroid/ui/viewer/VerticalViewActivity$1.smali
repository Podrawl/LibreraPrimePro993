.class Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;
.super Ljava/lang/Object;
.source "VerticalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 171
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->-$$Nest$fgethandler(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1$1;

    invoke-direct {v1, p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1$1;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
