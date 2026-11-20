.class public Lorg/ebookdroid/ui/viewer/ViewerActivityController;
.super Lorg/emdev/ui/actions/ActionController;
.source "ViewerActivityController.java"

# interfaces
.implements Lorg/ebookdroid/ui/viewer/IActivityController;
.implements Lorg/ebookdroid/core/events/DecodingProgressListener;
.implements Lorg/ebookdroid/core/events/CurrentPageListener;
.implements Lorg/ebookdroid/common/settings/listeners/IBookSettingsChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/emdev/ui/actions/ActionController<",
        "Lorg/ebookdroid/ui/viewer/VerticalViewActivity;",
        ">;",
        "Lorg/ebookdroid/ui/viewer/IActivityController;",
        "Lorg/ebookdroid/core/events/DecodingProgressListener;",
        "Lorg/ebookdroid/core/events/CurrentPageListener;",
        "Lorg/ebookdroid/common/settings/listeners/IBookSettingsChangeListener;"
    }
.end annotation


# instance fields
.field private codecType:Lorg/ebookdroid/BookType;

.field private controller:Lcom/foobnix/sys/VerticalModeController;

.field private final ctrl:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/ebookdroid/ui/viewer/IViewController;",
            ">;"
        }
    .end annotation
.end field

.field private documentModel:Lorg/ebookdroid/core/models/DocumentModel;

.field private final intent:Landroid/content/Intent;

.field private loadingCount:I

.field private m_fileName:Ljava/lang/String;

.field onBookLoaded:Ljava/lang/Runnable;

.field public pageCount:I

.field private title:Ljava/lang/String;

.field viewerActivity:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

.field private wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

.field private zoomModel:Lorg/ebookdroid/core/models/ZoomModel;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontroller(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/sys/VerticalModeController;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdocumentModel(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lorg/ebookdroid/core/models/DocumentModel;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetintent(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwrapperControlls(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    return-object p0
.end method

.method public constructor <init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V
    .locals 2

    .line 90
    invoke-direct {p0, p1}, Lorg/emdev/ui/actions/ActionController;-><init>(Ljava/lang/Object;)V

    .line 65
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->ctrl:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->loadingCount:I

    .line 91
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->viewerActivity:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    .line 92
    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    iput-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->intent:Landroid/content/Intent;

    .line 93
    invoke-static {p0}, Lorg/ebookdroid/common/settings/SettingsManager;->addListener(Ljava/lang/Object;)V

    .line 95
    new-instance v1, Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {v1, p1, p0}, Lcom/foobnix/sys/VerticalModeController;-><init>(Landroid/app/Activity;Lorg/ebookdroid/ui/viewer/ViewerActivityController;)V

    iput-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    .line 96
    new-instance p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {p1, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    .line 97
    const-string p1, "ViewerActivityController create"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public afterCreate(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V
    .locals 4

    .line 117
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    .line 119
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->chooseFullScreen(Landroid/app/Activity;I)V

    .line 121
    iget v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->loadingCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->loadingCount:I

    if-ne v0, v1, :cond_5

    .line 122
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->DM_STUB:Lorg/ebookdroid/core/models/DocumentModel;

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    .line 124
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->intent:Landroid/content/Intent;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 128
    :cond_0
    invoke-static {p1}, Lcom/foobnix/android/utils/Apps;->getBookPathFromActivity(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    .line 129
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->m_fileName:Ljava/lang/String;

    .line 130
    invoke-static {p1}, Lorg/ebookdroid/BookType;->getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->codecType:Lorg/ebookdroid/BookType;

    .line 132
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->m_fileName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->title:Ljava/lang/String;

    .line 134
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->m_fileName:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->title:Ljava/lang/String;

    .line 137
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->title:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Book-title"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 139
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->codecType:Lorg/ebookdroid/BookType;

    if-nez v0, :cond_2

    .line 140
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 141
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->application_cannot_open_the_book:I

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 144
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 145
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void

    .line 150
    :cond_2
    const-string v1, "codecType last"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 151
    new-instance v0, Lorg/ebookdroid/core/models/DocumentModel;

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->codecType:Lorg/ebookdroid/BookType;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/core/models/DocumentModel;-><init>(Lorg/ebookdroid/BookType;Lorg/ebookdroid/ui/viewer/IView;)V

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    .line 152
    invoke-virtual {v0, p0}, Lorg/ebookdroid/core/models/DocumentModel;->addListener(Ljava/lang/Object;)V

    .line 154
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/sys/VerticalModeController;->setCurrentBook(Ljava/io/File;)V

    .line 156
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShowEditIcon()V

    .line 158
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0, p1}, Lcom/foobnix/sys/VerticalModeController;->addRecent(Ljava/lang/String;)V

    .line 159
    invoke-static {p1}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    .line 161
    new-instance p1, Lcom/foobnix/model/AppBook$Diff;

    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Lcom/foobnix/model/AppBook$Diff;-><init>(Lcom/foobnix/model/AppBook;Lcom/foobnix/model/AppBook;)V

    .line 162
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    invoke-virtual {p0, v1, v0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onBookSettingsChanged(Lcom/foobnix/model/AppBook;Lcom/foobnix/model/AppBook;Lcom/foobnix/model/AppBook$Diff;)V

    .line 164
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->intent:Landroid/content/Intent;

    const-string v0, "id2"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 165
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showSelectTextMenu()V

    .line 168
    :cond_3
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->setTitle(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    :goto_0
    return-void

    .line 170
    :cond_5
    :goto_1
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUI()V

    return-void
.end method

.method public afterDestroy(Z)V
    .locals 1

    .line 253
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->onDestroy()V

    const/4 p1, 0x0

    .line 254
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "ViewerActivityController afterDestroy"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public afterPostCreate()V
    .locals 2

    .line 176
    iget v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->loadingCount:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    sget-object v1, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->DM_STUB:Lorg/ebookdroid/core/models/DocumentModel;

    if-eq v0, v1, :cond_1

    .line 177
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->intent:Landroid/content/Intent;

    const-string v1, "password"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 179
    const-string v0, ""

    .line 181
    :cond_0
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->m_fileName:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->startDecoding(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public askPassword(Ljava/lang/String;I)V
    .locals 3

    .line 258
    new-instance p2, Landroid/widget/EditText;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 259
    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v0, 0x81

    .line 260
    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 262
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 263
    sget v1, Lcom/foobnix/pdf/info/R$string;->enter_password:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 264
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x0

    .line 265
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 266
    sget v1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lorg/ebookdroid/ui/viewer/ViewerActivityController$2;

    invoke-direct {v2, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$2;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 273
    sget v1, Lcom/foobnix/pdf/info/R$string;->open_file:I

    new-instance v2, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;

    invoke-direct {v2, p0, p2, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$3;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 287
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public beforeCreate(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V
    .locals 1

    .line 105
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_0

    .line 106
    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->setManagedComponent(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public beforeDestroy()V
    .locals 2

    .line 240
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 242
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->view:Lorg/ebookdroid/ui/viewer/IView;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->onDestroy()V

    .line 243
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->recycle()Z

    .line 246
    :cond_0
    invoke-static {p0}, Lorg/ebookdroid/common/settings/SettingsManager;->removeListener(Ljava/lang/Object;)V

    :cond_1
    const/4 v0, 0x0

    .line 248
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ViewerActivityController beforeDestroy"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public closeActivity(Lorg/emdev/ui/actions/ActionEx;)V
    .locals 1

    .line 465
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->viewerActivity:Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->showInterstitial()V

    const/4 p1, 0x0

    .line 466
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "ViewerActivityController closeActivity"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public closeActivity1(Lorg/emdev/ui/actions/ActionEx;)V
    .locals 1

    .line 501
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->finish()V

    .line 503
    invoke-static {}, Ljava/lang/System;->gc()V

    const/4 p1, 0x0

    .line 506
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "ViewerActivityController closeActivity1"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public closeActivityFinal(Ljava/lang/Runnable;)V
    .locals 1

    .line 471
    new-instance v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;

    invoke-direct {v0, p0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$5;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Ljava/lang/Runnable;)V

    invoke-static {v0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    .line 497
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "closeActivity DONE"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public createWrapper(Lcom/foobnix/ui2/AdsFragmentActivity;)V
    .locals 3

    .line 333
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/android/utils/Apps;->getBookPathFromActivity(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    .line 337
    const-string v1, "createWrapper"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 338
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 339
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    goto :goto_0

    .line 341
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isLockPDF:Z

    if-eqz v0, :cond_1

    .line 342
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppSP;->isLocked:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 346
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 349
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initUI(Lcom/foobnix/ui2/AdsFragmentActivity;)V

    return-void
.end method

.method public currentPageChanged(II)V
    .locals 1

    .line 318
    iget-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {p2}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result p2

    if-lez p2, :cond_0

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 324
    :cond_0
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUI()V

    .line 326
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->setTitle(Ljava/lang/String;)V

    .line 327
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    iget-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/foobnix/sys/VerticalModeController;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public decodingProgressChanged(I)V
    .locals 0

    return-void
.end method

.method public final doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation

    .line 384
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v2

    new-instance v4, Lorg/ebookdroid/ui/viewer/ViewerActivityController$4;

    invoke-direct {v4, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$4;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)V

    move-object v1, p1

    move-object v3, p2

    move v5, p3

    move v6, p4

    invoke-interface/range {v0 .. v6}, Lorg/ebookdroid/core/DecodeService;->searchText(Ljava/lang/String;[Lorg/ebookdroid/core/Page;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/Runnable;II)V

    return-void
.end method

.method public getActionController()Lorg/emdev/ui/actions/IActionController;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation

    return-object p0
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 1

    .line 457
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 449
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0
.end method

.method public getDecodeService()Lorg/ebookdroid/core/DecodeService;
    .locals 1

    .line 431
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;
    .locals 1

    .line 445
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->ctrl:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/IViewController;

    return-object v0
.end method

.method public getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;
    .locals 1

    .line 441
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    return-object v0
.end method

.method public getListener()Lcom/foobnix/sys/VerticalModeController;
    .locals 1

    .line 101
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    return-object v0
.end method

.method public getView()Lorg/ebookdroid/ui/viewer/IView;
    .locals 1

    .line 453
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->view:Lorg/ebookdroid/ui/viewer/IView;

    return-object v0
.end method

.method public getWrapperControlls()Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
    .locals 1

    .line 546
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    return-object v0
.end method

.method public getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;
    .locals 1

    .line 424
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->zoomModel:Lorg/ebookdroid/core/models/ZoomModel;

    if-nez v0, :cond_0

    .line 425
    new-instance v0, Lorg/ebookdroid/core/models/ZoomModel;

    invoke-direct {v0}, Lorg/ebookdroid/core/models/ZoomModel;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->zoomModel:Lorg/ebookdroid/core/models/ZoomModel;

    .line 427
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->zoomModel:Lorg/ebookdroid/core/models/ZoomModel;

    return-object v0
.end method

.method public jumpToPage(IFFZ)Lorg/ebookdroid/core/ViewState;
    .locals 0

    if-eqz p4, :cond_0

    .line 370
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p2

    .line 371
    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result p2

    .line 372
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p3

    invoke-interface {p3, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(I)Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    .line 373
    iget-object p3, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {p3}, Lcom/foobnix/sys/VerticalModeController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object p3

    .line 374
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 375
    iget-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showHideHistory()V

    return-object p1

    .line 378
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(I)Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1
.end method

.method public onBookLoaded(Ljava/lang/Runnable;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onBookLoaded:Ljava/lang/Runnable;

    return-void
.end method

.method public onBookSettingsChanged(Lcom/foobnix/model/AppBook;Lcom/foobnix/model/AppBook;Lcom/foobnix/model/AppBook$Diff;)V
    .locals 1

    if-nez p2, :cond_0

    goto :goto_2

    .line 516
    :cond_0
    invoke-virtual {p3}, Lcom/foobnix/model/AppBook$Diff;->isSplitPagesChanged()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p3}, Lcom/foobnix/model/AppBook$Diff;->isCropPagesChanged()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    .line 518
    :cond_2
    :goto_0
    invoke-virtual {p0, p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->switchDocumentController(Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    .line 519
    invoke-virtual {p3}, Lcom/foobnix/model/AppBook$Diff;->isFirstTime()Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    .line 520
    invoke-interface {p1, v0}, Lorg/ebookdroid/ui/viewer/IViewController;->init(Lorg/emdev/ui/progress/IProgressIndicator;)V

    .line 521
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->show()V

    :cond_3
    const/4 p1, 0x1

    .line 525
    :goto_1
    invoke-virtual {p3}, Lcom/foobnix/model/AppBook$Diff;->isFirstTime()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 526
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {p2}, Lcom/foobnix/model/AppBook;->getZoom()F

    move-result p2

    invoke-virtual {v0, p2}, Lorg/ebookdroid/core/models/ZoomModel;->initZoom(F)V

    .line 529
    :cond_4
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    if-nez p1, :cond_5

    .line 531
    invoke-virtual {p3}, Lcom/foobnix/model/AppBook$Diff;->isEffectsChanged()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 533
    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IViewController;->toggleRenderingEffects()V

    .line 536
    :cond_5
    invoke-virtual {p3}, Lcom/foobnix/model/AppBook$Diff;->isAnimationTypeChanged()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 537
    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IViewController;->updateAnimationType()V

    :cond_6
    :goto_2
    return-void
.end method

.method public onConfigChanged()V
    .locals 1

    .line 362
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onConfigChanged()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 233
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onDestroy()V

    :cond_0
    const/4 v0, 0x0

    .line 236
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ViewerActivityController onDestroy"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 227
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onPause()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 353
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->controller:Lcom/foobnix/sys/VerticalModeController;

    if-eqz v0, :cond_0

    .line 354
    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->onResume()V

    .line 356
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->wrapperControlls:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    if-eqz v0, :cond_1

    .line 357
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onResume()V

    :cond_1
    return-void
.end method

.method public showDialog(Lorg/emdev/ui/actions/ActionEx;)V
    .locals 1

    .line 393
    const-string v0, "dialogId"

    invoke-virtual {p1, v0}, Lorg/emdev/ui/actions/ActionEx;->getParameter(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 394
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->showDialog(I)V

    return-void
.end method

.method public varargs showErrorDlg(I[Ljava/lang/Object;)V
    .locals 1

    .line 293
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 294
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public startDecoding(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 189
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->view:Lorg/ebookdroid/ui/viewer/IView;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;

    new-instance v2, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;

    invoke-direct {v2, p0, p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Ljava/lang/String;)V

    invoke-direct {v1, p0, p1, p2, v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 190
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected switchDocumentController(Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/ui/viewer/IViewController;
    .locals 2

    if-eqz p1, :cond_0

    .line 300
    :try_start_0
    sget-object p1, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-virtual {p1, p0}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->create(Lorg/ebookdroid/ui/viewer/IActivityController;)Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 302
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->ctrl:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/IViewController;

    .line 303
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/ebookdroid/core/models/ZoomModel;->removeListener(Ljava/lang/Object;)V

    .line 304
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->addListener(Ljava/lang/Object;)V

    .line 305
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->ctrl:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/IViewController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 308
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public toggleCrop(Z)V
    .locals 1

    .line 406
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->toggleRenderingEffects()V

    .line 408
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->switchDocumentController(Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    const/4 v0, 0x0

    .line 409
    invoke-interface {p1, v0}, Lorg/ebookdroid/ui/viewer/IViewController;->init(Lorg/emdev/ui/progress/IProgressIndicator;)V

    .line 410
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->show()V

    .line 412
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {p1}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentIndex()Lorg/ebookdroid/core/PageIndex;

    move-result-object p1

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v0

    .line 413
    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    .line 414
    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v0

    .line 412
    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->currentPageChanged(II)V

    return-void
.end method

.method public toggleNightMode()V
    .locals 2

    .line 399
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->toggleRenderingEffects()V

    .line 400
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->documentModel:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentIndex()Lorg/ebookdroid/core/PageIndex;

    move-result-object v0

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v1

    .line 401
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    .line 402
    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v1

    .line 400
    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->currentPageChanged(II)V

    return-void
.end method
