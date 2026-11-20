.class public Lcom/artifex/mupdf/fitz/DOM;
.super Ljava/lang/Object;
.source "DOM.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/DOM$DOMAttribute;
    }
.end annotation


# instance fields
.field protected pointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/DOM;->pointer:J

    return-void
.end method


# virtual methods
.method public native addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native appendChild(Lcom/artifex/mupdf/fitz/DOM;)V
.end method

.method public native attribute(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public native attributes()[Lcom/artifex/mupdf/fitz/DOM$DOMAttribute;
.end method

.method public native body()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native clone()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/DOM;->clone()Lcom/artifex/mupdf/fitz/DOM;

    move-result-object v0

    return-object v0
.end method

.method public native createElement(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native createTextNode(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public destroy()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/DOM;->finalize()V

    return-void
.end method

.method public native document()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method protected native finalize()V
.end method

.method public native find(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native findNext(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native firstChild()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native insertAfter(Lcom/artifex/mupdf/fitz/DOM;)V
.end method

.method public native insertBefore(Lcom/artifex/mupdf/fitz/DOM;)V
.end method

.method public native next()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native parent()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native previous()Lcom/artifex/mupdf/fitz/DOM;
.end method

.method public native remove()V
.end method

.method public native removeAttribute(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/DOM;
.end method
