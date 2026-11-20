.class public Lcom/foobnix/ui2/BooksService;
.super Ljava/lang/Object;
.source "BooksService.java"


# static fields
.field public static ACTION_REMOVE_DELETED:Ljava/lang/String; = "ACTION_REMOVE_DELETED"

.field public static ACTION_RUN_SELF_TEST:Ljava/lang/String; = "ACTION_RUN_SELF_TEST"

.field public static ACTION_RUN_SYNCRONICATION:Ljava/lang/String; = "ACTION_RUN_SYNCRONICATION"

.field public static ACTION_SEARCH_ALL:Ljava/lang/String; = "ACTION_SEARCH_ALL"

.field public static ACTION_SYNC_DROPBOX:Ljava/lang/String; = "ACTION_SYNC_DROPBOX"

.field public static INTENT_NAME:Ljava/lang/String; = "BooksServiceIntent"

.field public static RESULT_BUILD_LIBRARY:Ljava/lang/String; = "RESULT_BUILD_LIBRARY"

.field public static RESULT_NOTIFY_ALL:Ljava/lang/String; = "RESULT_NOTIFY_ALL"

.field public static RESULT_SEARCH_COUNT:Ljava/lang/String; = "RESULT_SEARCH_COUNT"

.field public static RESULT_SEARCH_FINISH:Ljava/lang/String; = "RESULT_SEARCH_FINISH"

.field public static RESULT_SEARCH_MESSAGE_TXT:Ljava/lang/String; = "RESULT_SEARCH_MESSAGE_TXT"

.field public static RESULT_SYNC_FINISH:Ljava/lang/String; = "RESULT_SYNC_FINISH"

.field public static TAG:Ljava/lang/String; = "BooksService"

.field public static volatile isRunning:Z = false


# instance fields
.field handler:Landroid/os/Handler;

.field isStartForeground:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lcom/foobnix/ui2/BooksService;->isStartForeground:Z

    return-void
.end method
