.class public interface abstract Lcom/artifex/mupdf/fitz/PDFDocument$JsEventListener;
.super Ljava/lang/Object;
.source "PDFDocument.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/artifex/mupdf/fitz/PDFDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "JsEventListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/PDFDocument$JsEventListener$AlertResult;
    }
.end annotation


# static fields
.field public static final BUTTON_CANCEL:I = 0x2

.field public static final BUTTON_GROUP_OK:I = 0x0

.field public static final BUTTON_GROUP_OK_CANCEL:I = 0x1

.field public static final BUTTON_GROUP_YES_NO:I = 0x2

.field public static final BUTTON_GROUP_YES_NO_CANCEL:I = 0x3

.field public static final BUTTON_NO:I = 0x3

.field public static final BUTTON_NONE:I = 0x0

.field public static final BUTTON_OK:I = 0x1

.field public static final BUTTON_YES:I = 0x4


# virtual methods
.method public abstract onAlert(Lcom/artifex/mupdf/fitz/PDFDocument;Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;Z)Lcom/artifex/mupdf/fitz/PDFDocument$JsEventListener$AlertResult;
.end method
