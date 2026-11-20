.class public Lcom/foobnix/pdf/info/wrapper/PasswordState;
.super Ljava/lang/Object;
.source "PasswordState.java"


# static fields
.field private static final PASSWORD_STATE:Ljava/lang/String; = "PasswordState"

.field private static instance:Lcom/foobnix/pdf/info/wrapper/PasswordState;


# instance fields
.field public appPassword:Ljava/lang/String;

.field public isFingerPrintPassword:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/wrapper/PasswordState;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->instance:Lcom/foobnix/pdf/info/wrapper/PasswordState;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->isFingerPrintPassword:Z

    .line 20
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    return-void
.end method

.method public static get()Lcom/foobnix/pdf/info/wrapper/PasswordState;
    .locals 1

    .line 14
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->instance:Lcom/foobnix/pdf/info/wrapper/PasswordState;

    return-object v0
.end method


# virtual methods
.method public hasPassword()Z
    .locals 1

    .line 24
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->isFingerPrintPassword:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public load(Landroid/content/Context;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 40
    :cond_0
    const-string v0, "PasswordState"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 41
    invoke-static {p0, p1}, Lcom/foobnix/android/utils/Objects;->loadFromSp(Ljava/lang/Object;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public save(Landroid/content/Context;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 32
    :cond_0
    const-string v0, "PasswordState"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 33
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/Objects;->saveToSP(Ljava/lang/Object;Landroid/content/SharedPreferences;)V

    return-void
.end method
