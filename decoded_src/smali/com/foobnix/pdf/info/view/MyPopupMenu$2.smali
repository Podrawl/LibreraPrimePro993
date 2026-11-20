.class Lcom/foobnix/pdf/info/view/MyPopupMenu$2;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "MyPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MyPopupMenu;->show(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemLayoutAdapter<",
        "Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

.field final synthetic val$p1:Landroid/widget/ListPopupWindow;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;ILjava/util/List;Landroid/widget/ListPopupWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;->val$p1:Landroid/widget/ListPopupWindow;

    invoke-direct {p0, p2, p3, p4}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public populateView(Landroid/view/View;ILcom/foobnix/pdf/info/view/MyPopupMenu$Menu;)V
    .locals 6

    .line 104
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 105
    sget v0, Lcom/foobnix/pdf/info/R$id;->profileLetter:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v1, 0x8

    .line 106
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 108
    iget-object v2, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->stringRes:Ljava/lang/String;

    .line 109
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 110
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    const/high16 v4, 0x41a00000    # 20.0f

    .line 111
    invoke-virtual {p2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 113
    invoke-static {p3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->-$$Nest$fgetfontPath(Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 114
    invoke-static {p3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->-$$Nest$fgetfontPath(Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/pdf/info/model/BookCSS;->getTypeFaceForFont(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    const/high16 v3, -0x1000000

    .line 117
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    :cond_1
    sget p2, Lcom/foobnix/pdf/info/R$id;->checkbox1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    .line 121
    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 123
    iget-object v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkboxString:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    .line 124
    invoke-virtual {p2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 125
    iget-object v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkboxString:Ljava/lang/String;

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    .line 126
    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 127
    iget-boolean v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkboxState:Z

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 128
    iget-object v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 132
    :cond_2
    sget p2, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    .line 133
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 134
    iget v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->iconRes:I

    if-eqz v3, :cond_9

    .line 135
    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 136
    iget v0, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->iconRes:I

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 137
    iget v0, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->iconRes:I

    sget v1, Lcom/foobnix/pdf/info/R$mipmap;->icon_pdf_pro:I

    if-eq v0, v1, :cond_8

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->active:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 139
    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->active:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, -0x333334

    .line 140
    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    goto :goto_2

    .line 143
    :cond_4
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->-$$Nest$fgetisTabsActivity(Lcom/foobnix/pdf/info/view/MyPopupMenu;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 144
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    if-eq v0, v4, :cond_6

    .line 145
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v0, -0x1

    .line 148
    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    goto :goto_2

    .line 146
    :cond_6
    :goto_0
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    goto :goto_2

    .line 151
    :cond_7
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextOrIconColor()I

    move-result v0

    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    goto :goto_2

    .line 138
    :cond_8
    :goto_1
    invoke-static {p2}, Lcom/foobnix/pdf/info/TintUtil;->setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    goto :goto_2

    .line 154
    :cond_9
    iget-object v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->drawable:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_a

    .line 155
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 156
    iget-object v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->letter:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v3, p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 158
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 160
    :cond_a
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 162
    :goto_2
    new-instance p2, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;

    invoke-direct {p2, p0, p3, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$1;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu$2;Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    new-instance p2, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$2;

    invoke-direct {p2, p0, p3, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$2$2;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu$2;Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public bridge synthetic populateView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 101
    check-cast p3, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$2;->populateView(Landroid/view/View;ILcom/foobnix/pdf/info/view/MyPopupMenu$Menu;)V

    return-void
.end method
