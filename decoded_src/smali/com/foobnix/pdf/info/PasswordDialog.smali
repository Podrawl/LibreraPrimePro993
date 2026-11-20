.class public Lcom/foobnix/pdf/info/PasswordDialog;
.super Ljava/lang/Object;
.source "PasswordDialog.java"


# static fields
.field public static EXTRA_APP_PASSWORD:Ljava/lang/String; = "EXTRA_APP_PASSWORD"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isNeedPasswordDialog(Landroid/app/Activity;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 33
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 37
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isAppPassword:Z

    if-nez v1, :cond_1

    return v0

    .line 41
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->isFingerPrintPassword:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    sget-object v2, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 45
    :cond_2
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->isFingerPrintPassword:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_3

    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-nez v0, :cond_3

    .line 47
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 51
    sget v1, Lcom/foobnix/pdf/info/R$string;->exit_application:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/foobnix/pdf/info/AppsConfig;->executorServiceSingle:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/foobnix/pdf/info/PasswordDialog$1;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/info/PasswordDialog$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 57
    invoke-virtual {v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v0

    .line 59
    new-instance v1, Landroid/os/CancellationSignal;

    invoke-direct {v1}, Landroid/os/CancellationSignal;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/PasswordDialog$2;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/info/PasswordDialog$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V

    :cond_3
    return v2

    .line 98
    :cond_4
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 99
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    sget-object v3, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 100
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const/4 v1, 0x0

    .line 101
    invoke-static {p0, v0, v1}, Lcom/foobnix/pdf/info/PasswordDialog;->showDialog(Landroid/app/Activity;ZLjava/lang/Runnable;)Landroid/app/AlertDialog;

    return v2

    :cond_5
    :goto_0
    return v0
.end method

.method static synthetic lambda$showDialog$0(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 135
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object p4

    iput-boolean p5, p4, Lcom/foobnix/pdf/info/wrapper/PasswordState;->isFingerPrintPassword:Z

    xor-int/lit8 p4, p5, 0x1

    .line 136
    invoke-static {p4}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p4

    invoke-virtual {p0, p4}, Landroid/widget/EditText;->setVisibility(I)V

    xor-int/lit8 p0, p5, 0x1

    .line 137
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setVisibility(I)V

    xor-int/lit8 p0, p5, 0x1

    .line 138
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setVisibility(I)V

    xor-int/lit8 p0, p5, 0x1

    .line 139
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public static showDialog(Landroid/app/Activity;ZLjava/lang/Runnable;)Landroid/app/AlertDialog;
    .locals 11

    .line 112
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 113
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    if-eqz p1, :cond_0

    .line 115
    sget v2, Lcom/foobnix/pdf/info/R$string;->set_an_application_password:I

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 117
    :cond_0
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 120
    :goto_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$layout;->dialog_app_password:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 122
    sget v3, Lcom/foobnix/pdf/info/R$id;->password:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    .line 123
    sget v3, Lcom/foobnix/pdf/info/R$id;->password2:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/widget/EditText;

    .line 124
    sget v3, Lcom/foobnix/pdf/info/R$id;->password2Logo:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 125
    sget v4, Lcom/foobnix/pdf/info/R$id;->password1Logo:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 128
    sget v6, Lcom/foobnix/pdf/info/R$id;->isFingerPrintPassword:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    const/16 v8, 0x8

    if-eqz p1, :cond_1

    move v9, v1

    goto :goto_1

    :cond_1
    move v9, v8

    .line 131
    :goto_1
    invoke-virtual {v7, v9}, Landroid/widget/EditText;->setVisibility(I)V

    if-eqz p1, :cond_2

    move v8, v1

    .line 132
    :cond_2
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    new-instance v8, Lcom/foobnix/pdf/info/PasswordDialog$$ExternalSyntheticLambda0;

    invoke-direct {v8, v5, v7, v3, v4}, Lcom/foobnix/pdf/info/PasswordDialog$$ExternalSyntheticLambda0;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 143
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/pdf/info/wrapper/PasswordState;->isFingerPrintPassword:Z

    invoke-virtual {v6, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    if-eqz p1, :cond_3

    .line 144
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_3

    sget-boolean v3, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-nez v3, :cond_3

    const/4 v1, 0x1

    :cond_3
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    if-eqz p1, :cond_4

    .line 148
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 149
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :cond_4
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 154
    sget v1, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance v2, Lcom/foobnix/pdf/info/PasswordDialog$3;

    invoke-direct {v2, v5}, Lcom/foobnix/pdf/info/PasswordDialog$3;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 161
    sget v1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/foobnix/pdf/info/PasswordDialog$4;

    invoke-direct {v2, p1, p0, p2, v5}, Lcom/foobnix/pdf/info/PasswordDialog$4;-><init>(ZLandroid/app/Activity;Ljava/lang/Runnable;Landroid/widget/EditText;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 174
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v8

    .line 176
    new-instance v0, Lcom/foobnix/pdf/info/PasswordDialog$5;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/PasswordDialog$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v8, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 184
    invoke-virtual {v8}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 186
    invoke-virtual {v8, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v4, Lcom/foobnix/pdf/info/PasswordDialog$6;

    move-object v10, p0

    move v6, p1

    move-object v9, p2

    invoke-direct/range {v4 .. v10}, Lcom/foobnix/pdf/info/PasswordDialog$6;-><init>(Landroid/widget/EditText;ZLandroid/widget/EditText;Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    new-instance p0, Lcom/foobnix/pdf/info/PasswordDialog$7;

    invoke-direct {p0, v8, v5}, Lcom/foobnix/pdf/info/PasswordDialog$7;-><init>(Landroid/app/AlertDialog;Landroid/widget/EditText;)V

    invoke-static {v5, p0}, Lcom/foobnix/pdf/info/view/EditTextHelper;->enableKeyboardSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    return-object v8
.end method
