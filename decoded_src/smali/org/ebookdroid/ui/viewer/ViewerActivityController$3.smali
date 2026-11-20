.class Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;
.super Ljava/lang/Object;
.source "ViewerActivityController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/ViewerActivityController;->askPassword(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iput-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->val$fileName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 276
    iget-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 277
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 278
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 279
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 280
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iget-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->val$fileName:Ljava/lang/String;

    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 281
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-virtual {p1, p2, v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->startDecoding(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 283
    :cond_0
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetcontroller(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/sys/VerticalModeController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/sys/VerticalModeController;->onCloseActivityAdnShowInterstial()V

    return-void
.end method
