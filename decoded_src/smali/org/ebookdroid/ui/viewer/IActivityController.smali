.class public interface abstract Lorg/ebookdroid/ui/viewer/IActivityController;
.super Ljava/lang/Object;
.source "IActivityController.java"

# interfaces
.implements Lorg/emdev/ui/actions/IActionController;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/emdev/ui/actions/IActionController<",
        "Lorg/ebookdroid/ui/viewer/VerticalViewActivity;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract getActionController()Lorg/emdev/ui/actions/IActionController;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract getActivity()Landroid/app/Activity;
.end method

.method public abstract getContext()Landroid/content/Context;
.end method

.method public abstract getDecodeService()Lorg/ebookdroid/core/DecodeService;
.end method

.method public abstract getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;
.end method

.method public abstract getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;
.end method

.method public abstract getListener()Lcom/foobnix/sys/VerticalModeController;
.end method

.method public abstract getView()Lorg/ebookdroid/ui/viewer/IView;
.end method

.method public abstract getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;
.end method

.method public abstract jumpToPage(IFFZ)Lorg/ebookdroid/core/ViewState;
.end method
