.class Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;
.super Ljava/lang/Object;
.source "VerticalViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

.field final synthetic val$currentPosition:Z


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 331
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iput-boolean p2, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;->val$currentPosition:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 335
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->doConfigChange()V

    .line 336
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;->this$0:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iget-boolean p2, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;->val$currentPosition:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iput-object p2, p1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitPosition:Ljava/lang/Boolean;

    return-void
.end method
