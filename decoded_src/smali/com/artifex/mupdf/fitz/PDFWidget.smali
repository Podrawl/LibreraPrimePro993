.class public Lcom/artifex/mupdf/fitz/PDFWidget;
.super Lcom/artifex/mupdf/fitz/PDFAnnotation;
.source "PDFWidget.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/PDFWidget$TextWidgetCharLayout;,
        Lcom/artifex/mupdf/fitz/PDFWidget$TextWidgetLineLayout;,
        Lcom/artifex/mupdf/fitz/PDFWidget$TextWidgetLayout;
    }
.end annotation


# static fields
.field public static final PDF_BTN_FIELD_IS_NO_TOGGLE_TO_OFF:I = 0x4000

.field public static final PDF_BTN_FIELD_IS_PUSHBUTTON:I = 0x10000

.field public static final PDF_BTN_FIELD_IS_RADIO:I = 0x8000

.field public static final PDF_CH_FIELD_IS_COMBO:I = 0x20000

.field public static final PDF_CH_FIELD_IS_EDIT:I = 0x40000

.field public static final PDF_CH_FIELD_IS_MULTI_SELECT:I = 0x200000

.field public static final PDF_CH_FIELD_IS_SORT:I = 0x80000

.field public static final PDF_FIELD_IS_NO_EXPORT:I = 0x4

.field public static final PDF_FIELD_IS_READ_ONLY:I = 0x1

.field public static final PDF_FIELD_IS_REQUIRED:I = 0x2

.field public static final PDF_SIGNATURE_DEFAULT_APPEARANCE:I = 0x3f

.field public static final PDF_SIGNATURE_SHOW_DATE:I = 0x4

.field public static final PDF_SIGNATURE_SHOW_DN:I = 0x2

.field public static final PDF_SIGNATURE_SHOW_GRAPHIC_NAME:I = 0x10

.field public static final PDF_SIGNATURE_SHOW_LABELS:I = 0x1

.field public static final PDF_SIGNATURE_SHOW_LOGO:I = 0x20

.field public static final PDF_SIGNATURE_SHOW_TEXT_NAME:I = 0x8

.field public static final PDF_TX_FIELD_IS_COMB:I = 0x1000000

.field public static final PDF_TX_FIELD_IS_MULTILINE:I = 0x1000

.field public static final PDF_TX_FIELD_IS_PASSWORD:I = 0x2000

.field public static final TX_FORMAT_DATE:I = 0x3

.field public static final TX_FORMAT_NONE:I = 0x0

.field public static final TX_FORMAT_NUMBER:I = 0x1

.field public static final TX_FORMAT_SPECIAL:I = 0x2

.field public static final TX_FORMAT_TIME:I = 0x4

.field public static final TYPE_BUTTON:I = 0x1

.field public static final TYPE_CHECKBOX:I = 0x2

.field public static final TYPE_COMBOBOX:I = 0x3

.field public static final TYPE_LISTBOX:I = 0x4

.field public static final TYPE_RADIOBUTTON:I = 0x5

.field public static final TYPE_SIGNATURE:I = 0x6

.field public static final TYPE_TEXT:I = 0x7

.field public static final TYPE_UNKNOWN:I


# instance fields
.field private fieldFlags:I

.field private fieldType:I

.field private maxLen:I

.field private options:[Ljava/lang/String;

.field private originalValue:Ljava/lang/String;

.field private textFormat:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    return-void
.end method

.method protected constructor <init>(J)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFAnnotation;-><init>(J)V

    return-void
.end method

.method public static previewSignature(IIILcom/artifex/mupdf/fitz/PKCS7Signer;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v4, 0x3f

    const/4 v5, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    .line 193
    invoke-static/range {v0 .. v7}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignatureNative(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p0

    return-object p0
.end method

.method public static previewSignature(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 0

    .line 187
    invoke-static/range {p0 .. p7}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignatureNative(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p0

    return-object p0
.end method

.method public static previewSignature(IIILcom/artifex/mupdf/fitz/PKCS7Signer;Lcom/artifex/mupdf/fitz/Image;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v4, 0x3f

    move v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 190
    invoke-static/range {v0 .. v7}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignatureNative(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p0

    return-object p0
.end method

.method public static previewSignature(IILcom/artifex/mupdf/fitz/PKCS7Signer;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/16 v4, 0x3f

    const/4 v5, 0x0

    move v0, p0

    move v1, p1

    move-object v3, p2

    .line 199
    invoke-static/range {v0 .. v7}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignatureNative(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p0

    return-object p0
.end method

.method public static previewSignature(IILcom/artifex/mupdf/fitz/PKCS7Signer;Lcom/artifex/mupdf/fitz/Image;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/16 v4, 0x3f

    move v0, p0

    move v1, p1

    move-object v3, p2

    move-object v5, p3

    .line 196
    invoke-static/range {v0 .. v7}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignatureNative(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p0

    return-object p0
.end method

.method private static native previewSignatureNative(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;
.end method

.method private native signNative(Lcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Z
.end method


# virtual methods
.method public cancelEditing()V
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->originalValue:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/PDFWidget;->setValue(Ljava/lang/String;)Z

    const/4 v0, 0x0

    .line 154
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/PDFWidget;->setEditing(Z)V

    return-void
.end method

.method public native checkCertificate(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)I
.end method

.method public native checkDigest(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)I
.end method

.method public native clearSignature()V
.end method

.method public commitEditing(Ljava/lang/String;)Z
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->originalValue:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/PDFWidget;->setValue(Ljava/lang/String;)Z

    const/4 v0, 0x0

    .line 158
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/PDFWidget;->setEditing(Z)V

    .line 159
    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/PDFWidget;->setTextValue(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    return v1

    .line 162
    :cond_0
    invoke-virtual {p0, v1}, Lcom/artifex/mupdf/fitz/PDFWidget;->setEditing(Z)V

    return v0
.end method

.method public native getDistinguishedName(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)Lcom/artifex/mupdf/fitz/PKCS7DistinguishedName;
.end method

.method public getFieldFlags()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->fieldFlags:I

    return v0
.end method

.method public getFieldType()I
    .locals 1

    .line 91
    iget v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->fieldType:I

    return v0
.end method

.method public native getLabel()Ljava/lang/String;
.end method

.method public getMaxLen()I
    .locals 1

    .line 135
    iget v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->maxLen:I

    return v0
.end method

.method public getOptions()[Ljava/lang/String;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->options:[Ljava/lang/String;

    return-object v0
.end method

.method public getTextFormat()I
    .locals 1

    .line 138
    iget v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->textFormat:I

    return v0
.end method

.method public native getValue()Ljava/lang/String;
.end method

.method public native incrementalChangeAfterSigning()Z
.end method

.method public isButton()Z
    .locals 3

    .line 106
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public isCheckbox()Z
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isChoice()Z
    .locals 2

    .line 170
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isComb()Z
    .locals 2

    .line 132
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldFlags()I

    move-result v0

    const/high16 v1, 0x1000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isComboBox()Z
    .locals 2

    .line 174
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public native isEditing()Z
.end method

.method public isListBox()Z
    .locals 2

    .line 177
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isMultiline()Z
    .locals 1

    .line 126
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldFlags()I

    move-result v0

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPassword()Z
    .locals 1

    .line 129
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldFlags()I

    move-result v0

    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPushButton()Z
    .locals 2

    .line 110
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isRadioButton()Z
    .locals 2

    .line 116
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isReadOnly()Z
    .locals 2

    .line 97
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldFlags()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public native isSigned()Z
.end method

.method public isText()Z
    .locals 2

    .line 123
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getFieldType()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public native layoutTextWidget()Lcom/artifex/mupdf/fitz/PDFWidget$TextWidgetLayout;
.end method

.method public previewSignature(FLcom/artifex/mupdf/fitz/PKCS7Signer;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 3

    .line 216
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getBounds()Lcom/artifex/mupdf/fitz/Rect;

    move-result-object v0

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr p1, v1

    .line 218
    iget v1, v0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v2, v0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 219
    iget v2, v0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v0, v0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float/2addr v2, v0

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 220
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getLanguage()I

    move-result v0

    invoke-static {v1, p1, v0, p2}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignature(IIILcom/artifex/mupdf/fitz/PKCS7Signer;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p1

    return-object p1
.end method

.method public previewSignature(FLcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 10

    .line 202
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getBounds()Lcom/artifex/mupdf/fitz/Rect;

    move-result-object v0

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr p1, v1

    .line 204
    iget v1, v0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v2, v0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 205
    iget v1, v0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v0, v0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 206
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getLanguage()I

    move-result v4

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-static/range {v2 .. v9}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignature(IIILcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p1

    return-object p1
.end method

.method public previewSignature(FLcom/artifex/mupdf/fitz/PKCS7Signer;Lcom/artifex/mupdf/fitz/Image;)Lcom/artifex/mupdf/fitz/Pixmap;
    .locals 3

    .line 209
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getBounds()Lcom/artifex/mupdf/fitz/Rect;

    move-result-object v0

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr p1, v1

    .line 211
    iget v1, v0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v2, v0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 212
    iget v2, v0, Lcom/artifex/mupdf/fitz/Rect;->x1:F

    iget v0, v0, Lcom/artifex/mupdf/fitz/Rect;->x0:F

    sub-float/2addr v2, v0

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 213
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getLanguage()I

    move-result v0

    invoke-static {v1, p1, v0, p2, p3}, Lcom/artifex/mupdf/fitz/PDFWidget;->previewSignature(IIILcom/artifex/mupdf/fitz/PKCS7Signer;Lcom/artifex/mupdf/fitz/Image;)Lcom/artifex/mupdf/fitz/Pixmap;

    move-result-object p1

    return-object p1
.end method

.method public native setChoiceValue(Ljava/lang/String;)Z
.end method

.method public native setEditing(Z)V
.end method

.method public native setTextValue(Ljava/lang/String;)Z
.end method

.method public native setValue(Ljava/lang/String;)Z
.end method

.method public sign(Lcom/artifex/mupdf/fitz/PKCS7Signer;)Z
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v2, 0x3f

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 230
    invoke-direct/range {v0 .. v5}, Lcom/artifex/mupdf/fitz/PDFWidget;->signNative(Lcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public sign(Lcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 224
    invoke-direct/range {p0 .. p5}, Lcom/artifex/mupdf/fitz/PDFWidget;->signNative(Lcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public sign(Lcom/artifex/mupdf/fitz/PKCS7Signer;Lcom/artifex/mupdf/fitz/Image;)Z
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v2, 0x3f

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    .line 227
    invoke-direct/range {v0 .. v5}, Lcom/artifex/mupdf/fitz/PDFWidget;->signNative(Lcom/artifex/mupdf/fitz/PKCS7Signer;ILcom/artifex/mupdf/fitz/Image;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public startEditing()V
    .locals 1

    const/4 v0, 0x1

    .line 149
    invoke-virtual {p0, v0}, Lcom/artifex/mupdf/fitz/PDFWidget;->setEditing(Z)V

    .line 150
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->getValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/artifex/mupdf/fitz/PDFWidget;->originalValue:Ljava/lang/String;

    return-void
.end method

.method public native textQuads()[Lcom/artifex/mupdf/fitz/Quad;
.end method

.method public native toggle()Z
.end method

.method public native validateSignature()I
.end method

.method public verify(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)Z
    .locals 2

    .line 236
    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/PDFWidget;->checkDigest(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 238
    :cond_0
    invoke-virtual {p0, p1}, Lcom/artifex/mupdf/fitz/PDFWidget;->checkCertificate(Lcom/artifex/mupdf/fitz/PKCS7Verifier;)I

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 240
    :cond_1
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFWidget;->incrementalChangeAfterSigning()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
