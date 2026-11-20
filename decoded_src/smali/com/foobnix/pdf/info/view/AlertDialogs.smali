.class public Lcom/foobnix/pdf/info/view/AlertDialogs;
.super Ljava/lang/Object;
.source "AlertDialogs.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static editFileTxt(Landroid/app/Activity;Ljava/io/File;Ljava/io/File;Lcom/foobnix/StringResponse;)V
    .locals 8

    .line 267
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 270
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 271
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->name:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 272
    invoke-virtual {v3}, Landroid/widget/EditText;->setSingleLine()V

    .line 275
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 276
    sget v1, Lcom/foobnix/pdf/info/R$string;->paste_or_type_text_in_here:I

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setHint(I)V

    const/16 v1, 0x30

    .line 277
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setGravity(I)V

    .line 278
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 279
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setMinWidth(I)V

    const v1, 0x20001

    .line 282
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 284
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 285
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 286
    invoke-static {p1, v1}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 p1, 0x2

    .line 289
    new-array p1, p1, [Landroid/view/View;

    const/4 v4, 0x0

    aput-object v3, p1, v4

    aput-object v2, p1, v1

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/UI;->verticalLayout(Landroid/app/Activity;[Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 292
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 294
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$16;

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/info/view/AlertDialogs$16;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 302
    sget p1, Lcom/foobnix/pdf/info/R$string;->save:I

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$17;

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/info/view/AlertDialogs$17;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 310
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    .line 311
    new-instance p1, Lcom/foobnix/pdf/info/view/AlertDialogs$18;

    invoke-direct {p1, v2, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$18;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {v6, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 319
    invoke-virtual {v6}, Landroid/app/AlertDialog;->show()V

    const/4 p1, -0x1

    .line 321
    invoke-virtual {v6, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$19;

    move-object v5, p0

    move-object v4, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/foobnix/pdf/info/view/AlertDialogs$19;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/io/File;Landroid/app/Activity;Landroid/app/AlertDialog;Lcom/foobnix/StringResponse;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$showTTSDebug$0(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 210
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method public static openUrl(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 41
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 42
    sget v1, Lcom/foobnix/pdf/info/R$string;->open_web_page:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 43
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 44
    sget v1, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance v2, Lcom/foobnix/pdf/info/view/AlertDialogs$2;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/pdf/info/view/AlertDialogs$2;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/foobnix/pdf/info/view/AlertDialogs$1;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/view/AlertDialogs$1;-><init>()V

    .line 50
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 59
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 60
    new-instance v0, Lcom/foobnix/pdf/info/view/AlertDialogs$3;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 68
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 120
    invoke-static {p0, p1, p2, p3, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    .line 124
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 p1, 0x1

    .line 126
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 127
    new-instance p1, Lcom/foobnix/pdf/info/view/AlertDialogs$7;

    invoke-direct {p1, p3}, Lcom/foobnix/pdf/info/view/AlertDialogs$7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 137
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/info/view/AlertDialogs$8;

    invoke-direct {p2, p4}, Lcom/foobnix/pdf/info/view/AlertDialogs$8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 146
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 147
    new-instance p2, Lcom/foobnix/pdf/info/view/AlertDialogs$9;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$9;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 155
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showEditDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/StringResponse;)V
    .locals 2

    .line 214
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 217
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 220
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 222
    sget p2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$12;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/info/view/AlertDialogs$12;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 230
    sget p2, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$13;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/info/view/AlertDialogs$13;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 238
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 239
    new-instance v0, Lcom/foobnix/pdf/info/view/AlertDialogs$14;

    invoke-direct {v0, p1, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$14;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 247
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 249
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$15;

    invoke-direct {v1, p1, p3, p2, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$15;-><init>(Landroid/widget/EditText;Lcom/foobnix/StringResponse;Landroid/app/AlertDialog;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static showOkDialog(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/app/AlertDialog;
    .locals 1

    .line 80
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 p1, 0x1

    .line 82
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 83
    new-instance p1, Lcom/foobnix/pdf/info/view/AlertDialogs$4;

    invoke-direct {p1, p3}, Lcom/foobnix/pdf/info/view/AlertDialogs$4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 93
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/info/view/AlertDialogs$5;

    invoke-direct {p2, p4}, Lcom/foobnix/pdf/info/view/AlertDialogs$5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 102
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 103
    new-instance p2, Lcom/foobnix/pdf/info/view/AlertDialogs$6;

    invoke-direct {p2, p4, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$6;-><init>(Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 114
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-object p1
.end method

.method public static showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/app/AlertDialog;
    .locals 1

    .line 76
    sget v0, Lcom/foobnix/pdf/info/R$string;->ok:I

    invoke-static {p0, p1, v0, p2, p3}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method public static showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-static {p0, p1, p2, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/app/AlertDialog;

    return-void
.end method

.method public static showResultToasts(Landroid/content/Context;Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 35
    sget p1, Lcom/foobnix/pdf/info/R$string;->success:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/foobnix/pdf/info/R$string;->fail:I

    :goto_0
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static showTTSDebug(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 2

    .line 203
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 204
    sget v1, Lcom/foobnix/android/utils/Dips;->DP_800:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    const/4 v1, 0x1

    .line 205
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 207
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageHtml()Ljava/lang/String;

    move-result-object v1

    .line 208
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showViewDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/AlertDialog;

    move-result-object p0

    .line 210
    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$$ExternalSyntheticLambda0;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static showViewDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/AlertDialog;
    .locals 2

    const/4 v0, 0x1

    .line 159
    new-array v0, v0, [Landroid/view/View;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showViewDialog(Landroid/app/Activity;Ljava/lang/Runnable;[Landroid/view/View;)Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method public static varargs showViewDialog(Landroid/app/Activity;Ljava/lang/Runnable;[Landroid/view/View;)Landroid/app/AlertDialog;
    .locals 8

    .line 163
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 164
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 166
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 168
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    sget v4, Lcom/foobnix/android/utils/Dips;->DP_5:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_5:I

    sget v6, Lcom/foobnix/android/utils/Dips;->DP_5:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_5:I

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 170
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    array-length v1, p2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v5, p2, v4

    .line 173
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 175
    :cond_0
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->updateAllLinks(Landroid/view/View;)V

    .line 177
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 178
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 180
    sget p2, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v1, Lcom/foobnix/pdf/info/view/AlertDialogs$10;

    invoke-direct {v1}, Lcom/foobnix/pdf/info/view/AlertDialogs$10;-><init>()V

    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 186
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 187
    new-instance v0, Lcom/foobnix/pdf/info/view/AlertDialogs$11;

    invoke-direct {v0, p1, p0}, Lcom/foobnix/pdf/info/view/AlertDialogs$11;-><init>(Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 198
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    return-object p2
.end method
