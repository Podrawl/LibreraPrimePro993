.class public Lorg/ebookdroid/common/touch/DefaultGestureDetector;
.super Landroid/view/GestureDetector;
.source "DefaultGestureDetector.java"

# interfaces
.implements Lorg/ebookdroid/common/touch/IGestureDetector;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1, p2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    return-void
.end method


# virtual methods
.method public enabled()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
