.class public Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;
.super Lorg/emdev/ui/actions/ActionController;
.source "ActivityControllerStub.java"

# interfaces
.implements Lorg/ebookdroid/ui/viewer/IActivityController;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/emdev/ui/actions/ActionController<",
        "Lorg/ebookdroid/ui/viewer/VerticalViewActivity;",
        ">;",
        "Lorg/ebookdroid/ui/viewer/IActivityController;"
    }
.end annotation


# static fields
.field public static final DM_STUB:Lorg/ebookdroid/core/models/DocumentModel;

.field public static final STUB:Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;

.field public static final ZM_STUB:Lorg/ebookdroid/core/models/ZoomModel;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;

    invoke-direct {v0}, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;-><init>()V

    sput-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;

    .line 24
    new-instance v0, Lorg/ebookdroid/core/models/DocumentModel;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/ebookdroid/core/models/DocumentModel;-><init>(Lorg/ebookdroid/BookType;Lorg/ebookdroid/ui/viewer/IView;)V

    sput-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->DM_STUB:Lorg/ebookdroid/core/models/DocumentModel;

    .line 26
    new-instance v0, Lorg/ebookdroid/core/models/ZoomModel;

    invoke-direct {v0}, Lorg/ebookdroid/core/models/ZoomModel;-><init>()V

    sput-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->ZM_STUB:Lorg/ebookdroid/core/models/ZoomModel;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, v0, v0}, Lorg/emdev/ui/actions/ActionController;-><init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getActionController()Lorg/emdev/ui/actions/IActionController;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 35
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getDecodeService()Lorg/ebookdroid/core/DecodeService;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;
    .locals 1

    .line 60
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewContollerStub;

    return-object v0
.end method

.method public getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;
    .locals 1

    .line 50
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->DM_STUB:Lorg/ebookdroid/core/models/DocumentModel;

    return-object v0
.end method

.method public getListener()Lcom/foobnix/sys/VerticalModeController;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getView()Lorg/ebookdroid/ui/viewer/IView;
    .locals 1

    .line 55
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ViewStub;->STUB:Lorg/ebookdroid/ui/viewer/stubs/ViewStub;

    return-object v0
.end method

.method public getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;
    .locals 1

    .line 70
    sget-object v0, Lorg/ebookdroid/ui/viewer/stubs/ActivityControllerStub;->ZM_STUB:Lorg/ebookdroid/core/models/ZoomModel;

    return-object v0
.end method

.method public jumpToPage(IFFZ)Lorg/ebookdroid/core/ViewState;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method
