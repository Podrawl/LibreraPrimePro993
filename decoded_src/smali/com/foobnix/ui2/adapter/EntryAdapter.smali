.class public Lcom/foobnix/ui2/adapter/EntryAdapter;
.super Lcom/foobnix/ui2/AppRecycleAdapter;
.source "EntryAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/AppRecycleAdapter<",
        "Lcom/foobnix/opds/Entry;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final PD:I


# instance fields
.field private onLinkClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/opds/Link;",
            ">;"
        }
    .end annotation
.end field

.field private onRemoveLinkClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetonLinkClickListener(Lcom/foobnix/ui2/adapter/EntryAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/EntryAdapter;->onLinkClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonRemoveLinkClickListener(Lcom/foobnix/ui2/adapter/EntryAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/EntryAdapter;->onRemoveLinkClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 42
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    sput v0, Lcom/foobnix/ui2/adapter/EntryAdapter;->PD:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/foobnix/ui2/AppRecycleAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemViewType(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 55
    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/opds/Entry;

    .line 56
    move-object/from16 v2, p1

    check-cast v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    .line 57
    iget-object v3, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 59
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    const-string v5, ""

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v4, :cond_1

    .line 60
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 61
    iget-object v8, v1, Lcom/foobnix/opds/Entry;->year:Ljava/lang/String;

    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 62
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " ("

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v1, Lcom/foobnix/opds/Entry;->year:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ")"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 64
    :cond_0
    iget-object v8, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->title:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 67
    :cond_1
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 70
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v1, Lcom/foobnix/opds/Entry;->summary:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 71
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 72
    iget-object v8, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 73
    const-string v8, "\n"

    invoke-static {v4, v8, v5}, Lcom/foobnix/android/utils/TxtUtils;->replaceLast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 74
    iget-object v9, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->content:Landroid/widget/TextView;

    invoke-static {v8, v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v8, 0xc8

    if-lt v4, v8, :cond_2

    .line 77
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 78
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    new-instance v8, Lcom/foobnix/ui2/adapter/EntryAdapter$1;

    invoke-direct {v8, v0, v2}, Lcom/foobnix/ui2/adapter/EntryAdapter$1;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 86
    :cond_2
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 91
    :cond_3
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->content:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 92
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 95
    :goto_1
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    if-eqz v4, :cond_4

    .line 96
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->remove:Landroid/widget/ImageView;

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 97
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->remove:Landroid/widget/ImageView;

    new-instance v8, Lcom/foobnix/ui2/adapter/EntryAdapter$2;

    invoke-direct {v8, v0, v1}, Lcom/foobnix/ui2/adapter/EntryAdapter$2;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/opds/Entry;)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 109
    :cond_4
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->remove:Landroid/widget/ImageView;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 112
    :goto_2
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->author:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 113
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    iget-object v8, v1, Lcom/foobnix/opds/Entry;->author:Ljava/lang/String;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 115
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->authorUrl:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 116
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    sget v8, Lcom/foobnix/pdf/info/R$color;->tint_blue:I

    invoke-static {v3, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v4, :cond_5

    .line 118
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->uiTextColor:I

    invoke-static {v4, v8}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 120
    :cond_5
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    new-instance v8, Lcom/foobnix/ui2/adapter/EntryAdapter$3;

    invoke-direct {v8, v0, v1}, Lcom/foobnix/ui2/adapter/EntryAdapter$3;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/opds/Entry;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 131
    :cond_6
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    :cond_7
    :goto_3
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 135
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->category:Landroid/widget/TextView;

    iget-object v8, v1, Lcom/foobnix/opds/Entry;->category:Ljava/lang/String;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->category:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 138
    :cond_8
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->category:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 141
    :goto_4
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->category:Landroid/widget/TextView;

    new-instance v8, Lcom/foobnix/ui2/adapter/EntryAdapter$4;

    invoke-direct {v8, v0}, Lcom/foobnix/ui2/adapter/EntryAdapter$4;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->links:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 150
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->downloadLinks:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 152
    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 155
    iget-object v4, v1, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v8, v5

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x4

    const/4 v11, 0x1

    const/4 v12, 0x2

    if-eqz v9, :cond_19

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/foobnix/opds/Link;

    .line 156
    iget-object v13, v1, Lcom/foobnix/opds/Entry;->author:Ljava/lang/String;

    iput-object v13, v9, Lcom/foobnix/opds/Link;->author:Ljava/lang/String;

    .line 157
    const-string v13, "MY_LOGO"

    iget-object v14, v9, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_18

    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isThumbnail()Z

    move-result v13

    if-eqz v13, :cond_9

    goto/16 :goto_a

    .line 162
    :cond_9
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isSearchLink()Z

    move-result v13

    const/4 v14, -0x2

    if-eqz v13, :cond_a

    .line 163
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 165
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 167
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 168
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    .line 169
    invoke-virtual {v12}, Landroid/widget/EditText;->setSingleLine()V

    const/16 v11, 0x190

    .line 170
    invoke-static {v11}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v11

    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setMinimumWidth(I)V

    .line 171
    sget v11, Lcom/foobnix/pdf/info/R$string;->search:I

    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setHint(I)V

    .line 173
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/16 v13, 0x2a

    .line 174
    invoke-static {v13}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setMinimumWidth(I)V

    .line 175
    sget v13, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_28_search:I

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 176
    invoke-static {v11}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 178
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v13, v6, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, 0x0

    invoke-direct {v13, v14, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v13, Lcom/foobnix/ui2/adapter/EntryAdapter$5;

    invoke-direct {v13, v0, v12, v9, v3}, Lcom/foobnix/ui2/adapter/EntryAdapter$5;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/widget/EditText;Lcom/foobnix/opds/Link;Landroid/content/Context;)V

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    new-instance v9, Lcom/foobnix/ui2/adapter/EntryAdapter$6;

    invoke-direct {v9, v0, v11}, Lcom/foobnix/ui2/adapter/EntryAdapter$6;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/widget/ImageView;)V

    invoke-static {v12, v9}, Lcom/foobnix/pdf/info/view/EditTextHelper;->enableKeyboardSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 208
    iget-object v9, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->links:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    .line 210
    :cond_a
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isImageLink()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 211
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 212
    iget-object v6, v9, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    const-string v10, "thumbnail"

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_6

    .line 216
    :cond_b
    iget-object v6, v9, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->opdsLargeCovers:Z

    if-eqz v6, :cond_c

    .line 217
    new-instance v6, Lcom/foobnix/pdf/info/view/ScaledImageView;

    iget-object v8, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Lcom/foobnix/pdf/info/view/ScaledImageView;-><init>(Landroid/content/Context;)V

    .line 218
    sget v8, Lcom/foobnix/ui2/adapter/EntryAdapter;->PD:I

    invoke-virtual {v6, v8, v8, v8, v8}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setPadding(IIII)V

    .line 220
    invoke-static {v3}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v8

    iget-object v10, v9, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    invoke-virtual {v8, v10}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 222
    iget-object v8, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->links:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v11

    div-int/2addr v11, v12

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    iget-object v8, v9, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    .line 225
    new-instance v10, Lcom/foobnix/ui2/adapter/EntryAdapter$7;

    invoke-direct {v10, v0, v3, v9}, Lcom/foobnix/ui2/adapter/EntryAdapter$7;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/content/Context;Lcom/foobnix/opds/Link;)V

    invoke-virtual {v6, v10}, Lcom/foobnix/pdf/info/view/ScaledImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    :goto_6
    const/16 v13, 0x8

    goto/16 :goto_b

    .line 235
    :cond_d
    iget-object v6, v9, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    if-eqz v6, :cond_c

    iget-object v6, v9, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v12, "application/atom+xml"

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    iget-object v6, v9, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v12, ";profile"

    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_e

    iget-object v6, v9, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    if-nez v6, :cond_e

    goto :goto_6

    .line 237
    :cond_e
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isWebLink()Z

    move-result v6

    if-eqz v6, :cond_f

    iget-object v6, v9, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f

    goto :goto_6

    .line 239
    :cond_f
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isDisabled()Z

    move-result v6

    if-eqz v6, :cond_10

    goto :goto_6

    .line 242
    :cond_10
    new-instance v6, Landroid/widget/TextView;

    iget-object v12, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v6, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 243
    sget v12, Lcom/foobnix/ui2/adapter/EntryAdapter;->PD:I

    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 245
    new-instance v12, Lcom/foobnix/ui2/adapter/EntryAdapter$8;

    invoke-direct {v12, v0, v9}, Lcom/foobnix/ui2/adapter/EntryAdapter$8;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/opds/Link;)V

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    new-instance v12, Lcom/foobnix/ui2/adapter/EntryAdapter$9;

    invoke-direct {v12, v0, v2}, Lcom/foobnix/ui2/adapter/EntryAdapter$9;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;)V

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 262
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->getDownloadDisplayFormat()Ljava/lang/String;

    move-result-object v12

    .line 263
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isOpdsLink()Z

    move-result v13

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    filled-new-array {v12, v13}, [Ljava/lang/Object;

    move-result-object v13

    const-string v15, "downloadFormat"

    invoke-static {v15, v13}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v12, :cond_13

    .line 265
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isOpdsLink()Z

    move-result v13

    if-nez v13, :cond_13

    .line 266
    iget-object v13, v9, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    if-eqz v13, :cond_11

    iget-object v12, v9, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    goto :goto_7

    :cond_11
    const-string v13, ".zip"

    invoke-virtual {v12, v13, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    :goto_7
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v12, 0x11

    .line 267
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 268
    sget v12, Lcom/foobnix/pdf/info/R$drawable;->bg_border_blue_entry:I

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/16 v12, 0x28

    .line 269
    invoke-static {v12}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setMinimumWidth(I)V

    .line 271
    iget-object v9, v9, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    if-eqz v9, :cond_12

    .line 273
    sget v9, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_589_book_open:I

    invoke-static {v3, v9}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 274
    invoke-virtual {v6}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v12

    invoke-static {v9, v12}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    const/4 v12, 0x6

    .line 276
    invoke-static {v12}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/4 v12, 0x0

    .line 277
    invoke-virtual {v6, v9, v12, v12, v12}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 279
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setActivated(Z)V

    .line 282
    :cond_12
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 283
    invoke-static {v10}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v10

    invoke-virtual {v9, v7, v7, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 285
    iget-object v10, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->downloadLinks:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_6

    .line 287
    :cond_13
    iget-object v10, v9, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    if-eqz v10, :cond_14

    iget-object v9, v9, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    goto :goto_8

    :cond_14
    invoke-virtual {v9}, Lcom/foobnix/opds/Link;->isOpdsLink()Z

    move-result v10

    if-eqz v10, :cond_15

    move-object v9, v5

    goto :goto_8

    :cond_15
    iget-object v9, v9, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 288
    :goto_8
    invoke-static {v9}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_16

    .line 289
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v13, 0x8

    goto :goto_9

    :cond_16
    const/16 v13, 0x8

    .line 291
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 293
    :goto_9
    sget v9, Lcom/foobnix/pdf/info/R$color;->tint_blue:I

    invoke-static {v3, v9}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v9, :cond_17

    .line 296
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->uiTextColor:I

    invoke-static {v6, v9}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 305
    :cond_17
    iget-object v9, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->links:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_b

    :cond_18
    :goto_a
    move v13, v6

    .line 158
    iget-object v6, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 160
    invoke-static {v3}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v6

    iget-object v9, v9, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    invoke-virtual {v6, v9}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v6

    iget-object v9, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v6, v9}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :goto_b
    move v6, v13

    goto/16 :goto_5

    .line 311
    :cond_19
    iget-object v3, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v0, v3, v1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V

    .line 313
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v1, v12, :cond_1a

    .line 314
    iget-object v1, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_1a
    const/4 v1, 0x5

    .line 318
    new-array v1, v1, [Landroid/view/View;

    iget-object v3, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->title:Landroid/widget/TextView;

    aput-object v3, v1, v7

    iget-object v3, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->content:Landroid/widget/TextView;

    aput-object v3, v1, v11

    iget-object v3, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->author:Landroid/widget/TextView;

    aput-object v3, v1, v12

    const/4 v3, 0x3

    iget-object v4, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->category:Landroid/widget/TextView;

    aput-object v4, v1, v3

    iget-object v2, v2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    aput-object v2, v1, v10

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->setInkTextView([Landroid/view/View;)V

    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    .line 49
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_entry:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 50
    new-instance p2, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;-><init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setOnLinkClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/opds/Link;",
            ">;)V"
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter;->onLinkClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnRemoveLinkClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/opds/Entry;",
            ">;)V"
        }
    .end annotation

    .line 331
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter;->onRemoveLinkClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method
