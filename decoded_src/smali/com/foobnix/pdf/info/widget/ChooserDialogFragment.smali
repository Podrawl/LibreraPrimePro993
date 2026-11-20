.class public Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "ChooserDialogFragment.java"


# instance fields
.field private onSelectListener:Lcom/foobnix/android/utils/ResultResponse2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse2<",
            "Ljava/lang/String;",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetonSelectListener(Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;)Lcom/foobnix/android/utils/ResultResponse2;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->onSelectListener:Lcom/foobnix/android/utils/ResultResponse2;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;
    .locals 4

    .line 50
    new-instance v0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;-><init>()V

    .line 51
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 52
    const-string v2, "EXTRA_TYPE"

    sget v3, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 53
    const-string v2, "EXTRA_TEXT"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 55
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string p1, "da"

    invoke-virtual {v0, p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-object v0
.end method

.method public static chooseFileorFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;
    .locals 4

    .line 60
    new-instance v0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;-><init>()V

    .line 61
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 62
    const-string v2, "EXTRA_TYPE"

    sget v3, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE_OR_FOLDER:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 63
    const-string v2, "EXTRA_TEXT"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 65
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string p1, "da"

    invoke-virtual {v0, p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-object v0
.end method

.method public static chooseFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;
    .locals 4

    .line 36
    new-instance v0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;-><init>()V

    .line 37
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 38
    const-string v2, "EXTRA_TYPE"

    sget v3, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FOLDER:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 39
    const-string v2, "EXTRA_PATH"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 42
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string p1, "da"

    invoke-virtual {v0, p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 44
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static createFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;
    .locals 4

    .line 70
    new-instance v0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;-><init>()V

    .line 71
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 72
    const-string v2, "EXTRA_TYPE"

    sget v3, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_CREATE_FILE:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 73
    const-string v2, "EXTRA_TEXT"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 75
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string p1, "da"

    invoke-virtual {v0, p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const/4 p1, 0x1

    .line 81
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setRetainInstance(Z)V

    .line 82
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 83
    sget p2, Lcom/foobnix/pdf/info/R$id;->metaGenreID:I

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setId(I)V

    .line 85
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->newInstance(Landroid/os/Bundle;)Lcom/foobnix/ui2/fragment/BrowseFragment2;

    move-result-object p2

    .line 87
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p3

    sget v0, Lcom/foobnix/pdf/info/R$id;->metaGenreID:I

    const-string v1, "fr"

    invoke-virtual {p3, v0, p2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 89
    new-instance p3, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$1;

    invoke-direct {p3, p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$1;-><init>(Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->setOnCloseAction(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 97
    new-instance p3, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;

    invoke-direct {p3, p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment$2;-><init>(Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->setOnPositiveAction(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 107
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p2

    sget p3, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {p2, p3}, Landroid/app/Dialog;->setTitle(I)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 30
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    .line 31
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 32
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/app/Activity;)V

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 114
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 115
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 116
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 117
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    move-object v2, v0

    check-cast v2, Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 119
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onResume()V

    return-void
.end method

.method public setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse2<",
            "Ljava/lang/String;",
            "Landroid/app/Dialog;",
            ">;)V"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->onSelectListener:Lcom/foobnix/android/utils/ResultResponse2;

    return-void
.end method
