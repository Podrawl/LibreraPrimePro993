.class public Lcom/foobnix/pdf/info/widget/FontDialog;
.super Ljava/lang/Object;
.source "FontDialog.java"


# direct methods
.method static bridge synthetic -$$Nest$smupdateTextTag(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/widget/FontDialog;->updateTextTag(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getItemPos(Landroid/widget/TextView;)I
    .locals 0

    .line 95
    invoke-virtual {p0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/foobnix/pdf/info/widget/FontDialog;->getItemPos(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getItemPos(Ljava/lang/String;)I
    .locals 2

    .line 101
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFonts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 103
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return v0
.end method

.method public static initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V
    .locals 0

    .line 36
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p5

    invoke-virtual {p5}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFonts()Ljava/util/List;

    move-result-object p5

    .line 38
    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/widget/FontDialog;->updateTextTag(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 40
    new-instance p2, Lcom/foobnix/pdf/info/widget/FontDialog$1;

    invoke-direct {p2, p5, p1}, Lcom/foobnix/pdf/info/widget/FontDialog$1;-><init>(Ljava/util/List;Landroid/widget/TextView;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    invoke-virtual {p0, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p4, Lcom/foobnix/pdf/info/widget/FontDialog$2;

    invoke-direct {p4, p1, p5}, Lcom/foobnix/pdf/info/widget/FontDialog$2;-><init>(Landroid/widget/TextView;Ljava/util/List;)V

    invoke-virtual {p2, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    new-instance p2, Lcom/foobnix/pdf/info/widget/FontDialog$3;

    invoke-direct {p2, p1, p5}, Lcom/foobnix/pdf/info/widget/FontDialog$3;-><init>(Landroid/widget/TextView;Ljava/util/List;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 14

    .line 116
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_fonts:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    .line 118
    sget v0, Lcom/foobnix/pdf/info/R$id;->normalFontSpinner:I

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 119
    sget v0, Lcom/foobnix/pdf/info/R$id;->boldFontSpinner:I

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 120
    sget v1, Lcom/foobnix/pdf/info/R$id;->italicFontSpinner:I

    invoke-virtual {v4, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 121
    sget v2, Lcom/foobnix/pdf/info/R$id;->boldItalicFontSpinner:I

    invoke-virtual {v4, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 122
    sget v6, Lcom/foobnix/pdf/info/R$id;->headersFontSpinner:I

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Landroid/widget/TextView;

    .line 123
    sget v6, Lcom/foobnix/pdf/info/R$id;->capitalFontSpinner:I

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Landroid/widget/TextView;

    .line 124
    sget v6, Lcom/foobnix/pdf/info/R$id;->capitalLetterSize:I

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Landroid/widget/TextView;

    .line 126
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    sget v7, Lcom/foobnix/pdf/info/R$id;->normalFontUp:I

    sget v8, Lcom/foobnix/pdf/info/R$id;->normalFontDown:I

    sget v9, Lcom/foobnix/pdf/info/R$id;->textFontNormal:I

    invoke-static/range {v4 .. v9}, Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V

    move-object v12, v5

    .line 127
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget-object v6, v5, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    sget v7, Lcom/foobnix/pdf/info/R$id;->boldFontUp:I

    sget v8, Lcom/foobnix/pdf/info/R$id;->boldFontDown:I

    sget v9, Lcom/foobnix/pdf/info/R$id;->textFontBold:I

    move-object v5, v0

    invoke-static/range {v4 .. v9}, Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V

    .line 128
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget-object v6, v5, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    sget v7, Lcom/foobnix/pdf/info/R$id;->italicFontUp:I

    sget v8, Lcom/foobnix/pdf/info/R$id;->italicFontDown:I

    sget v9, Lcom/foobnix/pdf/info/R$id;->textFontItalic:I

    move-object v5, v1

    invoke-static/range {v4 .. v9}, Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V

    .line 129
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget-object v6, v5, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    sget v7, Lcom/foobnix/pdf/info/R$id;->boldItalicFontUp:I

    sget v8, Lcom/foobnix/pdf/info/R$id;->boldItalicFontDown:I

    sget v9, Lcom/foobnix/pdf/info/R$id;->textFontBoldItalic:I

    move-object v5, v2

    invoke-static/range {v4 .. v9}, Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V

    .line 130
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget-object v6, v5, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    sget v7, Lcom/foobnix/pdf/info/R$id;->headersFontUp:I

    sget v8, Lcom/foobnix/pdf/info/R$id;->headersFontDown:I

    sget v9, Lcom/foobnix/pdf/info/R$id;->textFontHeaders:I

    move-object v5, v10

    invoke-static/range {v4 .. v9}, Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V

    .line 131
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget-object v6, v5, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    sget v7, Lcom/foobnix/pdf/info/R$id;->capitalFontUp:I

    sget v8, Lcom/foobnix/pdf/info/R$id;->capitalFontDown:I

    sget v9, Lcom/foobnix/pdf/info/R$id;->textFontCapital:I

    move-object v5, v11

    invoke-static/range {v4 .. v9}, Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V

    .line 133
    sget v6, Lcom/foobnix/pdf/info/R$id;->textFontCapital:I

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 135
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 136
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "<b>"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v9, 0x1

    invoke-virtual {v7, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, "</b>"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    sget-object v6, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual/range {p2 .. p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    sget-object v6, Lorg/ebookdroid/BookType;->ZIP:Lorg/ebookdroid/BookType;

    invoke-virtual/range {p2 .. p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_0
    move v3, v9

    .line 139
    :cond_1
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v3

    .line 140
    sget v6, Lcom/foobnix/pdf/info/R$id;->isFB2:I

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    .line 142
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 143
    sget p0, Lcom/foobnix/pdf/info/R$string;->customize_fonts:I

    invoke-virtual {v3, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 144
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 146
    sget p0, Lcom/foobnix/pdf/info/R$string;->apply:I

    move-object v11, v5

    new-instance v5, Lcom/foobnix/pdf/info/widget/FontDialog$4;

    move-object v7, v0

    move-object v8, v1

    move-object v9, v2

    move-object v6, v12

    move-object v12, p1

    invoke-direct/range {v5 .. v12}, Lcom/foobnix/pdf/info/widget/FontDialog$4;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v3, p0, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 162
    sget p0, Lcom/foobnix/pdf/info/R$id;->isFirstLetter:I

    invoke-virtual {v4, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/CheckBox;

    .line 163
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isCapitalLetter:Z

    invoke-virtual {p0, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 164
    new-instance v0, Lcom/foobnix/pdf/info/widget/FontDialog$5;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/FontDialog$5;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 172
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterSize:I

    int-to-float p0, p0

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%.1f em"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v13, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    invoke-static {v13}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 175
    new-instance p0, Lcom/foobnix/pdf/info/widget/FontDialog$6;

    invoke-direct {p0, v13}, Lcom/foobnix/pdf/info/widget/FontDialog$6;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v13, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    sget p0, Lcom/foobnix/pdf/info/R$id;->capitalLetterColor:I

    invoke-virtual {v4, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 201
    const-string v0, "#800000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    const/high16 v1, -0x1000000

    const/high16 v2, -0x10000

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors([I)V

    .line 202
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterColor:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 203
    new-instance v0, Lcom/foobnix/pdf/info/widget/FontDialog$7;

    move-object/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/info/widget/FontDialog$7;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnColorChanged(Lcom/foobnix/StringResponse;)V

    .line 213
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v0, Lcom/foobnix/pdf/info/widget/FontDialog$8;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/widget/FontDialog$8;-><init>()V

    invoke-virtual {v3, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 219
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static updateTextTag(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 110
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 111
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    invoke-static {p1}, Lcom/foobnix/pdf/info/model/BookCSS;->getTypeFaceForFont(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method
