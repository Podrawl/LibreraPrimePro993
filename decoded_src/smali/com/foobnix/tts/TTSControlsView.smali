.class public Lcom/foobnix/tts/TTSControlsView;
.super Landroid/widget/FrameLayout;
.source "TTSControlsView.java"


# instance fields
.field private colorTint:I

.field private controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field handler:Landroid/os/Handler;

.field private layoutMp3:Landroid/view/View;

.field private seekCurrent:Landroid/widget/TextView;

.field private seekMax:Landroid/widget/TextView;

.field private seekMp3:Landroid/widget/SeekBar;

.field private trackName:Landroid/widget/TextView;

.field private ttsDialog:Landroid/widget/ImageView;

.field private ttsNextTrack:Landroid/widget/ImageView;

.field private ttsPlayPause:Landroid/widget/ImageView;

.field private ttsPrevTrack:Landroid/widget/ImageView;

.field update:Ljava/lang/Runnable;

.field view:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontroller(Lcom/foobnix/tts/TTSControlsView;)Lcom/foobnix/pdf/info/wrapper/DocumentController;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlayoutMp3(Lcom/foobnix/tts/TTSControlsView;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->layoutMp3:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetseekCurrent(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->seekCurrent:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetseekMax(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->seekMax:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetseekMp3(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/SeekBar;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->seekMp3:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettrackName(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetttsPlayPause(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 93
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 54
    new-instance p2, Lcom/foobnix/tts/TTSControlsView$1;

    invoke-direct {p2, p0}, Lcom/foobnix/tts/TTSControlsView$1;-><init>(Lcom/foobnix/tts/TTSControlsView;)V

    iput-object p2, p0, Lcom/foobnix/tts/TTSControlsView;->update:Ljava/lang/Runnable;

    .line 95
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSControlsView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->tts_mp3_line:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    .line 96
    invoke-virtual {p0, p2}, Lcom/foobnix/tts/TTSControlsView;->addView(Landroid/view/View;)V

    .line 98
    iget-object p2, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    .line 99
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v2, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    .line 102
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v2, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 103
    iget-object v2, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 105
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsPrevTrack:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    .line 106
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsNextTrack:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    .line 107
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v4, Lcom/foobnix/pdf/info/R$id;->trackName:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    .line 109
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsDialog:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsDialog:Landroid/widget/ImageView;

    const/16 v4, 0x8

    .line 110
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 111
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTintColor()I

    move-result v3

    iput v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    const/16 v5, 0xf0

    .line 117
    invoke-static {p2, v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 118
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    iget v6, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v3, v6, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 119
    iget v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v0, v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 120
    iget v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v2, v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 121
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsDialog:Landroid/widget/ImageView;

    iget v6, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v3, v6, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 122
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    iget v6, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v3, v6, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 123
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    iget v6, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v3, v6, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 124
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    iget v6, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {v3, v6}, Lcom/foobnix/pdf/info/TintUtil;->setTintText(Landroid/widget/TextView;I)V

    .line 128
    new-instance v3, Lcom/foobnix/tts/TTSControlsView$2;

    invoke-direct {v3, p0, p1}, Lcom/foobnix/tts/TTSControlsView$2;-><init>(Lcom/foobnix/tts/TTSControlsView;Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    new-instance v3, Lcom/foobnix/tts/TTSControlsView$3;

    invoke-direct {v3, p0, p1}, Lcom/foobnix/tts/TTSControlsView$3;-><init>(Lcom/foobnix/tts/TTSControlsView;Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    new-instance v3, Lcom/foobnix/tts/TTSControlsView$4;

    invoke-direct {v3, p0, p1}, Lcom/foobnix/tts/TTSControlsView$4;-><init>(Lcom/foobnix/tts/TTSControlsView;Landroid/content/Context;)V

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    iget-object v3, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    new-instance v6, Lcom/foobnix/tts/TTSControlsView$5;

    invoke-direct {v6, p0, p1}, Lcom/foobnix/tts/TTSControlsView$5;-><init>(Lcom/foobnix/tts/TTSControlsView;Landroid/content/Context;)V

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    new-instance v3, Lcom/foobnix/tts/TTSControlsView$6;

    invoke-direct {v3, p0}, Lcom/foobnix/tts/TTSControlsView$6;-><init>(Lcom/foobnix/tts/TTSControlsView;)V

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 203
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->handler:Landroid/os/Handler;

    .line 204
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v3, Lcom/foobnix/pdf/info/R$id;->seekMp3:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekMp3:Landroid/widget/SeekBar;

    .line 205
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v3, Lcom/foobnix/pdf/info/R$id;->seekCurrent:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekCurrent:Landroid/widget/TextView;

    .line 206
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v3, Lcom/foobnix/pdf/info/R$id;->seekMax:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekMax:Landroid/widget/TextView;

    .line 207
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    sget v3, Lcom/foobnix/pdf/info/R$id;->layoutMp3:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->layoutMp3:Landroid/view/View;

    .line 210
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekMp3:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {p1, v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;

    .line 213
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekMp3:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {p1, v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;

    .line 215
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekCurrent:Landroid/widget/TextView;

    iget v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {p1, v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintText(Landroid/widget/TextView;I)V

    .line 216
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->seekMax:Landroid/widget/TextView;

    iget v3, p0, Lcom/foobnix/tts/TTSControlsView;->colorTint:I

    invoke-static {p1, v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintText(Landroid/widget/TextView;I)V

    .line 218
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->layoutMp3:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 219
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSControlsView;->initMp3()V

    .line 221
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    new-instance v3, Lcom/foobnix/tts/TTSControlsView$7;

    invoke-direct {v3, p0}, Lcom/foobnix/tts/TTSControlsView$7;-><init>(Lcom/foobnix/tts/TTSControlsView;)V

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    new-instance v3, Lcom/foobnix/tts/TTSControlsView$8;

    invoke-direct {v3, p0}, Lcom/foobnix/tts/TTSControlsView$8;-><init>(Lcom/foobnix/tts/TTSControlsView;)V

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    invoke-static {}, Lcom/foobnix/tts/TTSTracks;->isMultyTracks()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 248
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 249
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 251
    :cond_0
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 252
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 257
    :goto_0
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    new-instance v3, Lcom/foobnix/tts/TTSControlsView$9;

    invoke-direct {v3, p0}, Lcom/foobnix/tts/TTSControlsView$9;-><init>(Lcom/foobnix/tts/TTSControlsView;)V

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x1

    .line 281
    new-array v3, p1, [Landroid/view/View;

    iget-object v4, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    aput-object v4, v3, v1

    invoke-static {v3}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 282
    new-array v3, p1, [Landroid/view/View;

    aput-object v0, v3, v1

    invoke-static {v3}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 283
    new-array v0, p1, [Landroid/view/View;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 284
    new-array v0, p1, [Landroid/view/View;

    iget-object v2, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 285
    new-array v0, p1, [Landroid/view/View;

    iget-object v2, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 286
    new-array v0, p1, [Landroid/view/View;

    iget-object v2, p0, Lcom/foobnix/tts/TTSControlsView;->ttsDialog:Landroid/widget/ImageView;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    .line 287
    new-array p1, p1, [Landroid/view/View;

    aput-object p2, p1, v1

    invoke-static {p1}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public addOnDialogRunnable(Ljava/lang/Runnable;)V
    .locals 2

    .line 296
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->ttsDialog:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 297
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->ttsDialog:Landroid/widget/ImageView;

    new-instance v1, Lcom/foobnix/tts/TTSControlsView$10;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/tts/TTSControlsView$10;-><init>(Lcom/foobnix/tts/TTSControlsView;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public initMp3()V
    .locals 2

    .line 307
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->layoutMp3:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 308
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->layoutMp3:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 309
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->view:Landroid/view/View;

    const-string v1, "#ddffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 312
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSControlsView;->udateButtons()V

    .line 314
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->seekMp3:Landroid/widget/SeekBar;

    new-instance v1, Lcom/foobnix/tts/TTSControlsView$11;

    invoke-direct {v1, p0}, Lcom/foobnix/tts/TTSControlsView$11;-><init>(Lcom/foobnix/tts/TTSControlsView;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 355
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 356
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 361
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 362
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 363
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onTTSStatus(Lcom/foobnix/tts/TtsStatus;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 368
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPlayPause:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    .line 369
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 370
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->update:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 2

    .line 375
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathGet()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;)V

    .line 376
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->update:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 0

    return-void
.end method

.method public setDC(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView;->controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-void
.end method

.method public udateButtons()V
    .locals 3

    .line 339
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView;->trackName:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2630 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/tts/TTSTracks;->getCurrentTrackName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    invoke-static {}, Lcom/foobnix/tts/TTSTracks;->isMultyTracks()Z

    move-result v0

    .line 342
    iget-object v1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsPrevTrack:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 343
    iget-object v1, p0, Lcom/foobnix/tts/TTSControlsView;->ttsNextTrack:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
