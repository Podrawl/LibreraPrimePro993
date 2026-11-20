.class public Lcom/foobnix/android/utils/UI;
.super Ljava/lang/Object;
.source "UI.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 53
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-object v0
.end method

.method public static button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 41
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public static horizontalLayout(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 1

    .line 24
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 25
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method public static text(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 30
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 31
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public static text(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    .line 35
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 36
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method public static uText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 47
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    return-object v0
.end method

.method public static varargs verticalLayout(Landroid/app/Activity;[Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 3

    .line 13
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 14
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-eqz p1, :cond_0

    .line 16
    array-length p0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    aget-object v2, p1, v1

    .line 17
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
