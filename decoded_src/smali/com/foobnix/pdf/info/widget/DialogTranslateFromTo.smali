.class public Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;
.super Ljava/lang/Object;
.source "DialogTranslateFromTo.java"


# static fields
.field public static final CHINESE_SIMPLE:Ljava/lang/String; = "zh-rCN"

.field public static final CHINESE_TRADITIOANAL:Ljava/lang/String; = "zh-rTW"

.field static langs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 37
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    .line 39
    const-string v1, "Afrikaans"

    const-string v2, "af"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Albanian"

    const-string v2, "sq"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Arabic"

    const-string v2, "ar"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Armenian"

    const-string v2, "hy"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Azerbaijani"

    const-string v2, "az"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Basque"

    const-string v2, "eu"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Belarusian"

    const-string v2, "be"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Bengali"

    const-string v2, "bn"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Bosnian"

    const-string v2, "bs"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Bulgarian"

    const-string v2, "bg"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Catalan"

    const-string v3, "ca"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Cebuano"

    const-string v3, "ceb"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Chichewa"

    const-string v3, "ny"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Chinese"

    const-string/jumbo v3, "zh"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Chinese Traditional"

    const-string/jumbo v3, "zh-TW"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Croatian"

    const-string v3, "hr"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Czech"

    const-string v3, "cs"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Danish"

    const-string v3, "da"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Dutch"

    const-string v3, "nl"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "English"

    const-string v3, "en"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Esperanto"

    const-string v3, "eo"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Estonian"

    const-string v3, "et"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Filipino"

    const-string v3, "tl"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Finnish"

    const-string v3, "fi"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "French"

    const-string v3, "fr"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Galician"

    const-string v3, "gl"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Georgian"

    const-string v3, "ka"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "German"

    const-string v3, "de"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Greek"

    const-string v3, "el"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Gujarati"

    const-string v4, "gu"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Haitian Creole"

    const-string v4, "ht"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Hausa"

    const-string v4, "ha"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Hebrew"

    const-string v4, "iw"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Hindi"

    const-string v4, "hi"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Hmong"

    const-string v4, "hmn"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Hungarian"

    const-string v4, "hu"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Icelandic"

    const-string v4, "is"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Igbo"

    const-string v4, "ig"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Indonesian"

    const-string v4, "id"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v1, "Irish"

    const-string v4, "ga"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Italian"

    const-string v6, "it"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Japanese"

    const-string v6, "ja"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Javanese"

    const-string v6, "jw"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Kannada"

    const-string v6, "kn"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Kazakh"

    const-string v6, "kk"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Khmer"

    const-string v6, "km"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Korean"

    const-string v6, "ko"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Lao"

    const-string v6, "lo"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Latin"

    const-string v6, "la"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Latvian"

    const-string v6, "lv"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Lithuanian"

    const-string v6, "lt"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Macedonian"

    const-string v6, "mk"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Malagasy"

    const-string v6, "mg"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Malay"

    const-string v6, "ms"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Malayalam"

    const-string v6, "ml"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Maltese"

    const-string v6, "mt"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Maori"

    const-string v6, "mi"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Marathi"

    const-string v6, "mr"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Mongolian"

    const-string v6, "mn"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Myanmar (Burmese)"

    const-string v6, "my"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Nepali"

    const-string v6, "ne"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Norwegian"

    const-string v6, "no"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Persian"

    const-string v6, "fa"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Polish"

    const-string v6, "pl"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Portuguese"

    const-string v6, "pt"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Punjabi"

    const-string v6, "ma"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Romanian"

    const-string v6, "ro"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Russian"

    const-string v6, "ru"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Serbian"

    const-string v6, "sr"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Sesotho"

    const-string v6, "st"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Sinhala"

    const-string v6, "si"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Slovak"

    const-string v6, "sk"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Slovenian"

    const-string v6, "sl"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Somali"

    const-string v6, "so"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Spanish"

    const-string v6, "es"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Sudanese"

    const-string v6, "su"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Swahili"

    const-string v6, "sw"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Swedish"

    const-string v6, "sv"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Tajik"

    const-string v6, "tg"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Tamil"

    const-string v6, "ta"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Telugu"

    const-string v6, "te"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Thai"

    const-string v6, "th"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Turkish"

    const-string v6, "tr"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Ukrainian"

    const-string v6, "uk"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Urdu"

    const-string v6, "ur"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Uzbek"

    const-string v6, "uz"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Vietnamese"

    const-string v6, "vi"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Welsh"

    const-string v6, "cy"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Yiddish"

    const-string/jumbo v6, "yi"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Yoruba"

    const-string/jumbo v6, "yo"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string v5, "Zulu"

    const-string/jumbo v6, "zu"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string/jumbo v1, "\u0411\u044a\u043b\u0433\u0430\u0440\u0441\u043a\u0438"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    sget-object v0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    const-string/jumbo v1, "\u0395\u03bb\u03bb\u03b7\u03bd\u03b9\u03ba\u03ac"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLanuageByCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 137
    :try_start_0
    sget-object v1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    if-eqz v1, :cond_6

    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    sget-object v1, Lcom/foobnix/model/AppState;->MY_SYSTEM_LANG:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 142
    sget-object v1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v2, Lcom/foobnix/pdf/info/R$string;->system_language:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    return-object p0

    .line 146
    :cond_1
    :try_start_1
    const-string/jumbo v1, "zh-rCN"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 147
    const-string/jumbo p0, "\u7b80\u4f53\u4e2d\u6587"

    return-object p0

    .line 149
    :cond_2
    const-string/jumbo v1, "zh-rTW"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 150
    const-string/jumbo p0, "\u7e41\u9ad4\u4e2d\u6587"

    return-object p0

    .line 152
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_4

    .line 153
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 155
    :cond_4
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, p0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v1, v1}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->firstUppercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    .line 158
    :try_start_2
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 161
    sget-object v1, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 162
    sget-object v3, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 163
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    return-object v2

    .line 138
    :cond_6
    :goto_0
    const-string p0, ""
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-object p0

    :catch_1
    move-exception v1

    .line 168
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_7
    return-object p0
.end method

.method public static getSelectedDictionary()Ljava/lang/String;
    .locals 1

    .line 179
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->rememberDict1:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->fetchDictName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSelectedDictionaryUnderline()Landroid/text/Spanned;
    .locals 2

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<u>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getSelectedDictionary()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</u>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    return-object v0
.end method

.method public static show(Landroid/app/Activity;ZLjava/lang/Runnable;Z)Landroid/app/AlertDialog;
    .locals 12

    .line 184
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 185
    sget v1, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 187
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_translate_from_to:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 189
    sget v2, Lcom/foobnix/pdf/info/R$id;->spinnerFrom:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/Spinner;

    .line 190
    sget v2, Lcom/foobnix/pdf/info/R$id;->spinnerTo:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/Spinner;

    .line 192
    sget v2, Lcom/foobnix/pdf/info/R$id;->imageOK:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 194
    sget v3, Lcom/foobnix/pdf/info/R$id;->onReverse:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz p1, :cond_0

    const/16 v4, 0x8

    .line 197
    invoke-virtual {v7, v4}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 198
    invoke-virtual {v8, v4}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 199
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 200
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 203
    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    sget-object v5, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 204
    new-instance v6, Ljava/util/ArrayList;

    sget-object v5, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->langs:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 206
    new-instance v5, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$1;

    const v9, 0x1090009

    invoke-direct {v5, p0, v9, v4}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$1;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v7, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 214
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->fromLang:Ljava/lang/String;

    invoke-interface {v6, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 216
    new-instance v5, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$2;

    invoke-direct {v5, p0, v9, v4}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$2;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v8, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 224
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->toLang:Ljava/lang/String;

    invoke-interface {v6, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v8, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 226
    sget v4, Lcom/foobnix/pdf/info/R$id;->dictionaries:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/widget/ListView;

    .line 228
    const-string v4, ""

    invoke-static {p0, v4}, Lcom/foobnix/pdf/info/DictsHelper;->getAllResolveInfoAsDictItem1(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    if-nez p1, :cond_1

    .line 230
    invoke-static {p0, v4}, Lcom/foobnix/pdf/info/DictsHelper;->getOnlineDicts(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v5, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 233
    :cond_1
    new-instance p1, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$3;

    sget v4, Lcom/foobnix/pdf/info/R$layout;->item_dict_line:I

    invoke-direct {p1, p0, v4, v5}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$3;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v11, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 246
    new-instance p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;

    invoke-direct {p0, v7, v8}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;-><init>(Landroid/widget/Spinner;Landroid/widget/Spinner;)V

    invoke-virtual {v3, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 260
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p1, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$5;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$5;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 268
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v9

    .line 269
    new-instance v3, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;

    move-object v10, p2

    move v4, p3

    invoke-direct/range {v3 .. v10}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;-><init>(ZLjava/util/List;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v11, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 291
    new-instance p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;

    invoke-direct {p0, v6, v7, v8, v9}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;-><init>(Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v9
.end method
