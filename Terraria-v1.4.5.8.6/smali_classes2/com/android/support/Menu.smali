.class public Lcom/android/support/Menu;
.super Ljava/lang/Object;
.source "Menu.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "Mod_Menu"


# instance fields
.field BTN_BORDER_COLOR:I

.field BTN_COLOR:I

.field BTN_CORNER:F

.field BtnOFF:I

.field BtnON:I

.field CategoryBG:I

.field CategoryTextColor:I

.field CheckBoxColor:I

.field CollapseColor:I

.field ICON_ALPHA:F

.field ICON_SIZE:I

.field MENU_CORNER:F

.field MENU_FEATURE_BG_COLOR:I

.field MENU_HEIGHT:I

.field MENU_WIDTH:I

.field NumberTxtColor:Ljava/lang/String;

.field POS_X:I

.field POS_Y:I

.field RadioColor:I

.field SeekBarColor:I

.field SeekBarThumbColor:I

.field SeekBarTrackColor:I

.field TEXT_COLOR:I

.field TEXT_COLOR_SECONDARY:I

.field ToggleOFF:I

.field ToggleON:I

.field getContext:Landroid/content/Context;

.field mCollapse:Landroid/widget/LinearLayout;

.field mCollapsed:Landroid/widget/RelativeLayout;

.field mExpanded:Landroid/widget/LinearLayout;

.field mRootContainer:Landroid/widget/RelativeLayout;

.field mSettings:Landroid/widget/LinearLayout;

.field private mSpringListener:Landroid/view/View$OnTouchListener;

.field mWindowManager:Landroid/view/WindowManager;

.field mods:Landroid/widget/LinearLayout;

.field overlayRequired:Z

.field rootFrame:Landroid/widget/FrameLayout;

.field scrlLL:Landroid/widget/LinearLayout$LayoutParams;

.field scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

.field scrollView:Landroid/widget/ScrollView;

.field startimage:Landroid/widget/ImageView;

.field stopChecking:Z

.field vmParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 25
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v2, "#FFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    const-string v3, "#B0B5C8"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/android/support/Menu;->TEXT_COLOR_SECONDARY:I

    const/4 v3, 0x0

    iput v3, v0, Lcom/android/support/Menu;->MENU_FEATURE_BG_COLOR:I

    const-string v4, "#663A4050"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    iput v5, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    const-string v5, "#6050586A"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    iput v5, v0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    const/16 v5, 0x122

    iput v5, v0, Lcom/android/support/Menu;->MENU_WIDTH:I

    const/16 v5, 0xdc

    iput v5, v0, Lcom/android/support/Menu;->MENU_HEIGHT:I

    iput v3, v0, Lcom/android/support/Menu;->POS_X:I

    const/16 v5, 0x64

    iput v5, v0, Lcom/android/support/Menu;->POS_Y:I

    const/high16 v5, 0x41f00000    # 30.0f

    iput v5, v0, Lcom/android/support/Menu;->MENU_CORNER:F

    const/high16 v5, 0x41400000    # 12.0f

    iput v5, v0, Lcom/android/support/Menu;->BTN_CORNER:F

    const/16 v6, 0x32

    iput v6, v0, Lcom/android/support/Menu;->ICON_SIZE:I

    const/high16 v6, 0x3f000000    # 0.5f

    iput v6, v0, Lcom/android/support/Menu;->ICON_ALPHA:F

    const-string v6, "#EE68AC"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->ToggleON:I

    const-string v7, "#484D5E"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->ToggleOFF:I

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->BtnON:I

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Lcom/android/support/Menu;->BtnOFF:I

    iput v3, v0, Lcom/android/support/Menu;->CategoryBG:I

    const-string v4, "#8E94A8"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->CategoryTextColor:I

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->SeekBarColor:I

    const-string v7, "#353A45"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->SeekBarTrackColor:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->SeekBarThumbColor:I

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/android/support/Menu;->CheckBoxColor:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/android/support/Menu;->RadioColor:I

    const-string v2, "#66252A38"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/android/support/Menu;->CollapseColor:I

    iput-object v6, v0, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    new-instance v2, Lcom/android/support/Menu$1;

    invoke-direct {v2, v0}, Lcom/android/support/Menu$1;-><init>(Lcom/android/support/Menu;)V

    iput-object v2, v0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    iput-object v1, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    sput-object v1, Lcom/android/support/Preferences;->context:Landroid/content/Context;

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    invoke-direct {v0}, Lcom/android/support/Menu;->onTouchListener()Landroid/view/View$OnTouchListener;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    iget-object v2, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    iget-object v2, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    iget v6, v0, Lcom/android/support/Menu;->ICON_ALPHA:F

    invoke-virtual {v2, v6}, Landroid/widget/RelativeLayout;->setAlpha(F)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v2, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget v9, v0, Lcom/android/support/Menu;->MENU_WIDTH:I

    invoke-direct {v0, v9}, Lcom/android/support/Menu;->dp(I)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const-string v9, "#E6232833"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    const-string v11, "#E60F1116"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    filled-new-array {v9, v11}, [I

    move-result-object v9

    invoke-direct {v2, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .local v2, "gdMenuBody":Landroid/graphics/drawable/GradientDrawable;
    iget v8, v0, Lcom/android/support/Menu;->MENU_CORNER:F

    invoke-virtual {v2, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const-string v8, "#50586A"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    invoke-virtual {v2, v9, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v8, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v8, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    iget-object v8, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    new-instance v11, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget v8, v0, Lcom/android/support/Menu;->ICON_SIZE:I

    int-to-float v8, v8

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    invoke-static {v7, v8, v11}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v8

    float-to-int v8, v8

    .local v8, "applyDimension":I
    iget-object v11, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    invoke-virtual {v11}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v8, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v11, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    invoke-virtual {v11}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v8, v11, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v11, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v0}, Lcom/android/support/Menu;->Icon()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v11

    .local v11, "decode":[B
    iget-object v12, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    array-length v13, v11

    invoke-static {v11, v3, v13}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v12, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    invoke-virtual {v12}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v13, 0xa

    invoke-direct {v0, v13}, Lcom/android/support/Menu;->convertDipToPixels(I)I

    move-result v14

    iput v14, v12, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget-object v12, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    invoke-direct {v0}, Lcom/android/support/Menu;->onTouchListener()Landroid/view/View$OnTouchListener;

    move-result-object v14

    invoke-virtual {v12, v14}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v12, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    new-instance v14, Lcom/android/support/Menu$2;

    invoke-direct {v14, v0}, Lcom/android/support/Menu$2;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual {v12, v14}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v12, Landroid/webkit/WebView;

    invoke-direct {v12, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .local v12, "wView":Landroid/webkit/WebView;
    new-instance v14, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v14, v10, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget v14, v0, Lcom/android/support/Menu;->ICON_SIZE:I

    int-to-float v14, v14

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v15

    invoke-static {v7, v14, v15}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v14

    float-to-int v14, v14

    .local v14, "applyDimension2":I
    invoke-virtual {v12}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    iput v14, v15, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v12}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    iput v14, v15, Landroid/view/ViewGroup$LayoutParams;->width:I

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<html><head></head><body style=\"margin: 0; padding: 0\"><img src=\""

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lcom/android/support/Menu;->IconWebViewData()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, "\" width=\""

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v15, v0, Lcom/android/support/Menu;->ICON_SIZE:I

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, "\" height=\""

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v15, v0, Lcom/android/support/Menu;->ICON_SIZE:I

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, "\" ></body></html>"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v15, "text/html"

    const-string v13, "utf-8"

    invoke-virtual {v12, v5, v15, v13}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v12, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget v5, v0, Lcom/android/support/Menu;->ICON_ALPHA:F

    invoke-virtual {v12, v5}, Landroid/webkit/WebView;->setAlpha(F)V

    invoke-virtual {v12}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, v9}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    invoke-direct {v0}, Lcom/android/support/Menu;->onTouchListener()Landroid/view/View$OnTouchListener;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v5, "settings":Landroid/widget/TextView;
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x17

    if-lt v13, v15, :cond_0

    const-string v13, "\u2699"

    goto :goto_0

    :cond_0
    const-string v13, "\ud83d\udd27"

    :goto_0
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v13, v0, Lcom/android/support/Menu;->TEXT_COLOR_SECONDARY:I

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v13, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v13, v10, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .local v13, "rlsettings":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v15, 0xb

    invoke-virtual {v13, v15}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/4 v15, 0x5

    const/16 v9, 0x14

    invoke-virtual {v13, v3, v15, v9, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Lcom/android/support/Menu$3;

    invoke-direct {v9, v0}, Lcom/android/support/Menu$3;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0}, Lcom/android/support/Menu;->SettingsList()[Ljava/lang/String;

    move-result-object v9

    iget-object v15, v0, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    invoke-direct {v0, v9, v15}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    new-instance v9, Landroid/widget/RelativeLayout;

    invoke-direct {v9, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .local v9, "titleText":Landroid/widget/RelativeLayout;
    const/16 v15, 0x1e

    const/16 v7, 0xf

    const/16 v3, 0x23

    invoke-virtual {v9, v3, v15, v3, v7}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    const/16 v3, 0x10

    invoke-virtual {v9, v3}, Landroid/widget/RelativeLayout;->setVerticalGravity(I)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v7, "title":Landroid/widget/TextView;
    iget v15, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41980000    # 19.0f

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .local v3, "rl":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v15, 0x9

    invoke-virtual {v3, v15}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v15, "subTitle":Landroid/widget/TextView;
    invoke-virtual {v15, v6}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget v10, v0, Lcom/android/support/Menu;->MENU_HEIGHT:I

    invoke-direct {v0, v10}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    move-object/from16 v21, v2

    .end local v2    # "gdMenuBody":Landroid/graphics/drawable/GradientDrawable;
    .local v21, "gdMenuBody":Landroid/graphics/drawable/GradientDrawable;
    const/4 v2, -0x1

    invoke-direct {v6, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v6, v0, Lcom/android/support/Menu;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v2, v0, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, v0, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-object v2, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    sget-boolean v10, Lcom/android/support/Preferences;->isExpanded:Z

    if-eqz v10, :cond_1

    iget-object v10, v0, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    goto :goto_1

    :cond_1
    iget-object v10, v0, Lcom/android/support/Menu;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    :goto_1
    invoke-virtual {v2, v10}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    iget v10, v0, Lcom/android/support/Menu;->MENU_FEATURE_BG_COLOR:I

    invoke-virtual {v2, v10}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    iget-object v2, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    const/4 v10, 0x0

    invoke-virtual {v2, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    move-object/from16 v17, v3

    const/16 v3, 0xa

    const/4 v6, 0x5

    .end local v3    # "rl":Landroid/widget/RelativeLayout$LayoutParams;
    .local v17, "rl":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v2, v10, v6, v10, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/animation/LayoutTransition;

    invoke-direct {v2}, Landroid/animation/LayoutTransition;-><init>()V

    .local v2, "transition":Landroid/animation/LayoutTransition;
    move-object v6, v4

    const-wide/16 v3, 0xc8

    invoke-virtual {v2, v3, v4}, Landroid/animation/LayoutTransition;->setDuration(J)V

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    iget-object v3, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v3, "footerLayout":Landroid/widget/LinearLayout;
    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    const/16 v4, 0x14

    const/16 v10, 0xa

    invoke-virtual {v3, v4, v10, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v4, "footerBtnStyle":Landroid/graphics/drawable/GradientDrawable;
    iget v10, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v10, v0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget v10, v0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    move-object/from16 v18, v2

    const/4 v2, 0x2

    .end local v2    # "transition":Landroid/animation/LayoutTransition;
    .local v18, "transition":Landroid/animation/LayoutTransition;
    invoke-virtual {v4, v2, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v2, "hideContainer":Landroid/widget/LinearLayout;
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v6

    move/from16 v22, v8

    move-object/from16 v23, v11

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v11, -0x2

    .end local v8    # "applyDimension":I
    .end local v11    # "decode":[B
    .local v22, "applyDimension":I
    .local v23, "decode":[B
    invoke-direct {v10, v8, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .local v10, "hideParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v6, 0xa

    invoke-virtual {v10, v8, v8, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x11

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v11, 0x14

    invoke-virtual {v2, v8, v11, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v8, "hideBtn":Landroid/widget/TextView;
    const-string v11, "CLOSE"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v11, Lcom/android/support/Menu$4;

    invoke-direct {v11, v0}, Lcom/android/support/Menu$4;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Lcom/android/support/Menu$5;

    invoke-direct {v11, v0}, Lcom/android/support/Menu$5;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v11, v0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v11, "minContainer":Landroid/widget/LinearLayout;
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v24, v8

    move-object/from16 v19, v10

    move-object/from16 v20, v13

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v13, -0x2

    .end local v8    # "hideBtn":Landroid/widget/TextView;
    .end local v10    # "hideParams":Landroid/widget/LinearLayout$LayoutParams;
    .end local v13    # "rlsettings":Landroid/widget/RelativeLayout$LayoutParams;
    .local v19, "hideParams":Landroid/widget/LinearLayout$LayoutParams;
    .local v20, "rlsettings":Landroid/widget/RelativeLayout$LayoutParams;
    .local v24, "hideBtn":Landroid/widget/TextView;
    invoke-direct {v6, v10, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .local v6, "minParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v8, 0xa

    invoke-virtual {v6, v8, v10, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v8, 0x11

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, 0x14

    invoke-virtual {v11, v10, v8, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v8, "closeBtn":Landroid/widget/TextView;
    const-string v10, "MINIMIZE"

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v10, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Lcom/android/support/Menu$6;

    invoke-direct {v10, v0}, Lcom/android/support/Menu$6;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v10, v0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v10, v0, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    iget-object v13, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    invoke-virtual {v10, v13}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    iget-object v10, v0, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    iget-object v13, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v13}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0}, Lcom/android/support/Menu;->IconWebViewData()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2

    iget-object v10, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    invoke-virtual {v10, v12}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_2
    iget-object v10, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    iget-object v13, v0, Lcom/android/support/Menu;->startimage:Landroid/widget/ImageView;

    invoke-virtual {v10, v13}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    :goto_2
    invoke-virtual {v9, v7}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    iget-object v10, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v10, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    iget-object v13, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v10, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v10, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1, v7, v15}, Lcom/android/support/Menu;->Init(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method private Button(Landroid/widget/LinearLayout;ILjava/lang/String;)V
    .locals 5
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "button":Landroid/widget/Button;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x14

    const/16 v3, 0xa

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 v2, -0x6

    if-ne p2, v2, :cond_0

    const-string v2, "\u25c0  Back to Menu"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget v2, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_0

    :cond_0
    invoke-static {p3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget v2, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    :goto_0
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v2, "btnDrawable":Landroid/graphics/drawable/GradientDrawable;
    iget v3, p0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v3, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x2

    iget v4, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v3, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Lcom/android/support/Menu$11;

    invoke-direct {v3, p0, p2, p3}, Lcom/android/support/Menu$11;-><init>(Lcom/android/support/Menu;ILjava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private ButtonLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featName"    # Ljava/lang/String;
    .param p3, "url"    # Ljava/lang/String;

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "button":Landroid/widget/Button;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x14

    const/16 v3, 0xa

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    iget v2, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v2, "btnDrawable":Landroid/graphics/drawable/GradientDrawable;
    iget v3, p0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v3, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x2

    iget v4, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v3, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Lcom/android/support/Menu$12;

    invoke-direct {v3, p0, p3}, Lcom/android/support/Menu$12;-><init>(Lcom/android/support/Menu;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private ButtonOnOff(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V
    .locals 9
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "switchedOn"    # Z

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v7, v0

    .local v7, "button":Landroid/widget/Button;
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v0, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v1, 0x14

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget v1, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const-string v1, "OnOff_"

    const-string v2, ""

    invoke-virtual {p3, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .local v5, "finalfeatName":Ljava/lang/String;
    invoke-static {p3, p2, p4}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v1

    .local v1, "isOn":Z
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v8, "btnDrawable":Landroid/graphics/drawable/GradientDrawable;
    iget v2, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x2

    iget v3, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v8, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    if-eqz v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": ON"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget v2, p0, Lcom/android/support/Menu;->BtnON:I

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": OFF"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget v2, p0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :goto_0
    invoke-virtual {v7, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v4, v1

    .local v4, "finalIsOn":Z
    iget-object v2, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v7, v2}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v2, Lcom/android/support/Menu$13;

    move-object v3, p0

    move v6, p2

    .end local p2    # "featNum":I
    .local v6, "featNum":I
    invoke-direct/range {v2 .. v8}, Lcom/android/support/Menu$13;-><init>(Lcom/android/support/Menu;ZLjava/lang/String;ILandroid/widget/Button;Landroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v7, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Category(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 5
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "text"    # Ljava/lang/String;

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "textView":Landroid/widget/TextView;
    iget v1, p0, Lcom/android/support/Menu;->CategoryBG:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget v1, p0, Lcom/android/support/Menu;->CategoryTextColor:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/16 v3, 0x19

    const/16 v4, 0x14

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private CheckBox(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V
    .locals 2
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "switchedOn"    # Z

    new-instance v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .local v0, "checkBox":Landroid/widget/CheckBox;
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget v1, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTextColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V

    nop

    iget v1, p0, Lcom/android/support/Menu;->CheckBoxColor:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    invoke-static {p3, p2, p4}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v1, Lcom/android/support/Menu$19;

    invoke-direct {v1, p0, p3, p2}, Lcom/android/support/Menu$19;-><init>(Lcom/android/support/Menu;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Collapse(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V
    .locals 13
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "expanded"    # Z

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v0

    .local v6, "layoutParamsLL":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v0, 0x14

    const/16 v2, 0xa

    const/4 v3, 0x5

    invoke-virtual {v6, v0, v2, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v2

    .local v7, "collapse":Landroid/widget/LinearLayout;
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x10

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setVerticalGravity(I)V

    const/4 v4, 0x1

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v8, Landroid/animation/LayoutTransition;

    invoke-direct {v8}, Landroid/animation/LayoutTransition;-><init>()V

    .local v8, "transition":Landroid/animation/LayoutTransition;
    const-wide/16 v9, 0xc8

    invoke-virtual {v8, v9, v10}, Landroid/animation/LayoutTransition;->setDuration(J)V

    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v9, "collapseSub":Landroid/widget/LinearLayout;
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setVerticalGravity(I)V

    const/4 v2, 0x0

    invoke-virtual {v9, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v3, 0x8

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iput-object v9, p0, Lcom/android/support/Menu;->mCollapse:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v3, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v3, "textView":Landroid/widget/TextView;
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v10, "gd":Landroid/graphics/drawable/GradientDrawable;
    iget v11, p0, Lcom/android/support/Menu;->CollapseColor:I

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v11, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v11, 0x2

    iget v12, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u25bd "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u25bd"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v11, 0x11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setGravity(I)V

    iget v11, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v11, 0x0

    invoke-virtual {v3, v11, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v3, v2, v0, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p3, :cond_0

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25b3 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u25b3"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object v0, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Lcom/android/support/Menu$21;

    move-object v1, p0

    move-object v5, p2

    move/from16 v2, p3

    move-object v4, v3

    move-object v3, v9

    .end local v9    # "collapseSub":Landroid/widget/LinearLayout;
    .local v3, "collapseSub":Landroid/widget/LinearLayout;
    .local v4, "textView":Landroid/widget/TextView;
    invoke-direct/range {v0 .. v5}, Lcom/android/support/Menu$21;-><init>(Lcom/android/support/Menu;ZLandroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private InputLNum(Landroid/widget/LinearLayout;ILjava/lang/String;J)V
    .locals 12
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "maxValue"    # J

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "linearLayout":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x14

    const/16 v3, 0xa

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v2, Landroid/widget/Button;

    iget-object v3, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v8, v2

    .local v8, "button":Landroid/widget/Button;
    invoke-static {p3, p2}, Lcom/android/support/Preferences;->loadPrefLong(Ljava/lang/String;I)J

    move-result-wide v2

    .local v2, "num":J
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": <font color=\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</font>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v11, v4

    .local v11, "btnDrawable":Landroid/graphics/drawable/GradientDrawable;
    iget v4, p0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v11, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v4, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v11, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x2

    iget v5, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v11, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v4, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v4, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Lcom/android/support/Menu$17;

    move-object v5, p0

    move v10, p2

    move-object v9, p3

    move-wide/from16 v6, p4

    invoke-direct/range {v4 .. v10}, Lcom/android/support/Menu$17;-><init>(Lcom/android/support/Menu;JLandroid/widget/Button;Ljava/lang/String;I)V

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private InputNum(Landroid/widget/LinearLayout;ILjava/lang/String;I)V
    .locals 10
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "maxValue"    # I

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "linearLayout":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x14

    const/16 v3, 0xa

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v2, Landroid/widget/Button;

    iget-object v3, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v7, v2

    .local v7, "button":Landroid/widget/Button;
    invoke-static {p3, p2}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v2

    .local v2, "num":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": <font color=\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "</font>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v3, "btnDrawable":Landroid/graphics/drawable/GradientDrawable;
    iget v4, p0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v4, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x2

    iget v5, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v4, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v4, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Lcom/android/support/Menu$16;

    move-object v5, p0

    move v9, p2

    move-object v8, p3

    move v6, p4

    .end local p2    # "featNum":I
    .end local p3    # "featName":Ljava/lang/String;
    .end local p4    # "maxValue":I
    .local v6, "maxValue":I
    .local v8, "featName":Ljava/lang/String;
    .local v9, "featNum":I
    invoke-direct/range {v4 .. v9}, Lcom/android/support/Menu$16;-><init>(Lcom/android/support/Menu;ILandroid/widget/Button;Ljava/lang/String;I)V

    invoke-virtual {v7, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private InputText(Landroid/widget/LinearLayout;ILjava/lang/String;)V
    .locals 7
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "linearLayout":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x14

    const/16 v3, 0xa

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v2, Landroid/widget/Button;

    iget-object v3, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v2, "button":Landroid/widget/Button;
    invoke-static {p3, p2}, Lcom/android/support/Preferences;->loadPrefString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .local v3, "string":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": <font color=\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</font>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v4, "btnDrawable":Landroid/graphics/drawable/GradientDrawable;
    iget v5, p0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v5, p0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v5, 0x2

    iget v6, p0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v5, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v5, p0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v5, Lcom/android/support/Menu$18;

    invoke-direct {v5, p0, v2, p3, p2}, Lcom/android/support/Menu$18;-><init>(Lcom/android/support/Menu;Landroid/widget/Button;Ljava/lang/String;I)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private RadioButton(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
    .locals 11
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "list"    # Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedList;

    const-string v1, ","

    invoke-virtual {p4, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .local v0, "lists":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v5, v1

    .local v5, "textView":Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v9, Landroid/widget/RadioGroup;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v9, v1}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .local v9, "radioGroup":Landroid/widget/RadioGroup;
    const/16 v1, 0x14

    const/4 v2, 0x5

    invoke-virtual {v9, v1, v2, v1, v2}, Landroid/widget/RadioGroup;->setPadding(IIII)V

    const/4 v1, 0x1

    invoke-virtual {v9, v1}, Landroid/widget/RadioGroup;->setOrientation(I)V

    invoke-virtual {v9, v5}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    new-instance v10, Landroid/widget/RadioButton;

    iget-object v3, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v3}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .local v10, "Radioo":Landroid/widget/RadioButton;
    move-object v6, p3

    .local v6, "finalfeatName":Ljava/lang/String;
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/lang/String;

    .local v7, "radioName":Ljava/lang/String;
    new-instance v3, Lcom/android/support/Menu$20;

    move-object v4, p0

    move v8, p2

    .end local p2    # "featNum":I
    .local v8, "featNum":I
    invoke-direct/range {v3 .. v10}, Lcom/android/support/Menu$20;-><init>(Lcom/android/support/Menu;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ILandroid/widget/RadioGroup;Landroid/widget/RadioButton;)V

    .local v3, "first_radio_listener":Landroid/view/View$OnClickListener;
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v10, p2}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x333334

    invoke-virtual {v10, p2}, Landroid/widget/RadioButton;->setTextColor(I)V

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, p2}, Landroid/widget/RadioButton;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x0

    invoke-virtual {v10, p2}, Landroid/widget/RadioButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    nop

    iget p2, v4, Lcom/android/support/Menu;->RadioColor:I

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {v10, p2}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v10, v3}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v9, v10}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .end local v3    # "first_radio_listener":Landroid/view/View$OnClickListener;
    .end local v6    # "finalfeatName":Ljava/lang/String;
    .end local v7    # "radioName":Ljava/lang/String;
    .end local v10    # "Radioo":Landroid/widget/RadioButton;
    add-int/lit8 v2, v2, 0x1

    move p2, v8

    goto :goto_0

    .end local v8    # "featNum":I
    .restart local p2    # "featNum":I
    :cond_0
    move-object v4, p0

    move v8, p2

    .end local v2    # "i":I
    .end local p2    # "featNum":I
    .restart local v8    # "featNum":I
    invoke-static {p3, v8}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result p2

    .local p2, "index":I
    if-lez p2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": <font color=\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v4, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p2, -0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, p2}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RadioButton;

    invoke-virtual {v2, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_1
    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private SeekBar(Landroid/widget/LinearLayout;ILjava/lang/String;II)V
    .locals 19
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "min"    # I
    .param p5, "max"    # I

    move-object/from16 v1, p0

    move-object/from16 v3, p3

    move/from16 v4, p2

    invoke-static {v3, v4}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v6

    .local v6, "loadedProg":I
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v0

    .local v7, "linearLayout":Landroid/widget/LinearLayout;
    const/16 v0, 0x19

    const/16 v2, 0xf

    invoke-virtual {v7, v0, v2, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v8, -0x2

    invoke-direct {v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v9, v2

    .local v9, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x14

    const/16 v10, 0xa

    invoke-virtual {v9, v2, v10, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v11, v2

    .local v11, "gd":Landroid/graphics/drawable/GradientDrawable;
    iget v2, v1, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v11, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v2, v1, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v11, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget v2, v1, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    const/4 v12, 0x2

    invoke-virtual {v11, v12, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v2, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v2, "textView":Landroid/widget/TextView;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ": <font color=\'"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v1, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "\'>"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    if-nez v6, :cond_0

    move/from16 v14, p4

    goto :goto_0

    :cond_0
    move v14, v6

    :goto_0
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v13, v1, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v13, 0x3

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setGravity(I)V

    invoke-direct {v1, v10}, Lcom/android/support/Menu;->dp(I)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v2, v14, v15, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v14, Landroid/widget/SeekBar;

    iget-object v12, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v14, v12}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .local v14, "seekBar":Landroid/widget/SeekBar;
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v12}, Landroid/widget/SeekBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v1, v10}, Lcom/android/support/Menu;->dp(I)I

    move-result v8

    const/4 v12, 0x5

    invoke-direct {v1, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v0

    invoke-direct {v1, v10}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    invoke-direct {v1, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    invoke-virtual {v14, v8, v0, v10, v12}, Landroid/widget/SeekBar;->setPadding(IIII)V

    move/from16 v8, p5

    invoke-virtual {v14, v8}, Landroid/widget/SeekBar;->setMax(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1a

    if-lt v0, v10, :cond_1

    move/from16 v0, p4

    invoke-virtual {v14, v0}, Landroid/widget/SeekBar;->setMin(I)V

    goto :goto_1

    :cond_1
    move/from16 v0, p4

    :goto_1
    if-nez v6, :cond_2

    move v10, v0

    goto :goto_2

    :cond_2
    move v10, v6

    :goto_2
    invoke-virtual {v14, v10}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v10, 0x0

    invoke-virtual {v14, v10}, Landroid/widget/SeekBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    nop

    invoke-virtual {v14, v10}, Landroid/widget/SeekBar;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    invoke-virtual {v14, v15}, Landroid/widget/SeekBar;->setSplitTrack(Z)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v10, "track":Landroid/graphics/drawable/GradientDrawable;
    iget v12, v1, Lcom/android/support/Menu;->SeekBarTrackColor:I

    invoke-virtual {v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v12, 0x6

    const/16 v18, 0x0

    invoke-direct {v1, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v10, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-direct {v1, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    invoke-virtual {v10, v5, v15}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v15, "clip":Landroid/graphics/drawable/GradientDrawable;
    iget v13, v1, Lcom/android/support/Menu;->SeekBarColor:I

    invoke-virtual {v15, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v1, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v15, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-direct {v1, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    invoke-virtual {v15, v5, v12}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    new-instance v5, Landroid/graphics/drawable/ClipDrawable;

    const/4 v12, 0x3

    const/4 v13, 0x1

    invoke-direct {v5, v15, v12, v13}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    move-object v12, v5

    .local v12, "progress":Landroid/graphics/drawable/ClipDrawable;
    new-instance v5, Landroid/graphics/drawable/LayerDrawable;

    const/4 v13, 0x2

    const/16 v17, 0x1

    new-array v13, v13, [Landroid/graphics/drawable/Drawable;

    aput-object v10, v13, v18

    aput-object v12, v13, v17

    invoke-direct {v5, v13}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    move-object v13, v5

    .local v13, "layerDrawable":Landroid/graphics/drawable/LayerDrawable;
    const/high16 v5, 0x1020000

    const/4 v0, 0x0

    invoke-virtual {v13, v0, v5}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    const v0, 0x102000d

    const/4 v5, 0x1

    invoke-virtual {v13, v5, v0}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    invoke-virtual {v14, v13}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v0, "thumb":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    iget v5, v1, Lcom/android/support/Menu;->SeekBarThumbColor:I

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v5, 0x12

    move-object/from16 v16, v2

    .end local v2    # "textView":Landroid/widget/TextView;
    .local v16, "textView":Landroid/widget/TextView;
    invoke-direct {v1, v5}, Lcom/android/support/Menu;->dp(I)I

    move-result v2

    invoke-direct {v1, v5}, Lcom/android/support/Menu;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    invoke-virtual {v14, v0}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x9

    invoke-direct {v1, v2}, Lcom/android/support/Menu;->dp(I)I

    move-result v2

    invoke-virtual {v14, v2}, Landroid/widget/SeekBar;->setThumbOffset(I)V

    move-object v2, v0

    .end local v0    # "thumb":Landroid/graphics/drawable/GradientDrawable;
    .local v2, "thumb":Landroid/graphics/drawable/GradientDrawable;
    new-instance v0, Lcom/android/support/Menu$10;

    move-object/from16 v5, v16

    move-object/from16 v16, v2

    move/from16 v2, p4

    .end local v2    # "thumb":Landroid/graphics/drawable/GradientDrawable;
    .local v5, "textView":Landroid/widget/TextView;
    .local v16, "thumb":Landroid/graphics/drawable/GradientDrawable;
    invoke-direct/range {v0 .. v5}, Lcom/android/support/Menu$10;-><init>(Lcom/android/support/Menu;ILjava/lang/String;ILandroid/widget/TextView;)V

    invoke-virtual {v14, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Spinner(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
    .locals 20
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "list"    # Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    new-instance v0, Ljava/util/LinkedList;

    const-string v3, ","

    move-object/from16 v9, p4

    invoke-virtual {v9, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    move-object v10, v0

    .local v10, "lists":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move/from16 v3, p2

    invoke-static {v2, v3}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v0

    .local v0, "selectedIndex":I
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    if-lt v0, v4, :cond_0

    const/4 v0, 0x0

    :cond_0
    move v11, v0

    .end local v0    # "selectedIndex":I
    .local v11, "selectedIndex":I
    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    .local v12, "currentSelected":Ljava/lang/String;
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v13, v0

    .local v13, "spinnerLayout":Landroid/widget/LinearLayout;
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v15, v0

    .local v15, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v0, 0x14

    const/16 v5, 0xa

    invoke-virtual {v15, v0, v5, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const/4 v5, 0x1

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v6, "gd":Landroid/graphics/drawable/GradientDrawable;
    iget v7, v1, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v7, v1, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v7, 0x2

    iget v8, v1, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v7, "header":Landroid/widget/LinearLayout;
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x10

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v14, 0x1e

    invoke-virtual {v7, v14, v0, v14, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v14, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "headerText":Landroid/widget/TextView;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v5, ": <font color=\'"

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v14, v1, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, "\'>"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, "</font>"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v1, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v14, 0x41500000    # 13.0f

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/TextView;

    iget-object v4, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v8, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v8, "arrow":Landroid/widget/TextView;
    const-string v4, "\u25bc"

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v1, Lcom/android/support/Menu;->TEXT_COLOR_SECONDARY:I

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v4, "dropdown":Landroid/widget/LinearLayout;
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x8

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const-string v14, "#30000000"

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/4 v14, 0x0

    .local v14, "i":I
    :goto_0
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    if-ge v14, v5, :cond_2

    move-object v5, v7

    move-object v7, v4

    .end local v4    # "dropdown":Landroid/widget/LinearLayout;
    .local v5, "header":Landroid/widget/LinearLayout;
    .local v7, "dropdown":Landroid/widget/LinearLayout;
    move v4, v14

    .local v4, "position":I
    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v19, v0

    .end local v0    # "headerText":Landroid/widget/TextView;
    .local v19, "headerText":Landroid/widget/TextView;
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/String;

    .local v0, "itemName":Ljava/lang/String;
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v2, "item":Landroid/widget/TextView;
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v1, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x28

    move-object/from16 v18, v0

    .end local v0    # "itemName":Ljava/lang/String;
    .local v18, "itemName":Ljava/lang/String;
    const/16 v0, 0x19

    const/16 v9, 0x1e

    invoke-virtual {v2, v3, v0, v9, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v17, 0x41500000    # 13.0f

    new-instance v0, Lcom/android/support/Menu$14;

    move/from16 v3, p2

    move-object v9, v5

    move-object/from16 v16, v6

    move-object/from16 v17, v10

    move-object/from16 v6, v18

    move-object/from16 v5, v19

    const/high16 v18, 0x41500000    # 13.0f

    move-object v10, v2

    move/from16 v19, v11

    const/4 v11, 0x1

    move-object/from16 v2, p3

    .end local v2    # "item":Landroid/widget/TextView;
    .end local v11    # "selectedIndex":I
    .end local v18    # "itemName":Ljava/lang/String;
    .local v5, "headerText":Landroid/widget/TextView;
    .local v6, "itemName":Ljava/lang/String;
    .local v9, "header":Landroid/widget/LinearLayout;
    .local v10, "item":Landroid/widget/TextView;
    .local v16, "gd":Landroid/graphics/drawable/GradientDrawable;
    .local v17, "lists":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v19, "selectedIndex":I
    invoke-direct/range {v0 .. v8}, Lcom/android/support/Menu$14;-><init>(Lcom/android/support/Menu;Ljava/lang/String;IILandroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-lez v14, :cond_1

    new-instance v0, Landroid/view/View;

    iget-object v2, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .local v0, "divider":Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "#15FFFFFF"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .end local v0    # "divider":Landroid/view/View;
    :cond_1
    const/4 v3, -0x1

    :goto_1
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .end local v4    # "position":I
    .end local v6    # "itemName":Ljava/lang/String;
    .end local v10    # "item":Landroid/widget/TextView;
    add-int/lit8 v14, v14, 0x1

    move/from16 v3, p2

    move-object/from16 v2, p3

    move-object v0, v5

    move-object v4, v7

    move-object v7, v9

    move-object/from16 v6, v16

    move-object/from16 v10, v17

    move/from16 v11, v19

    const/4 v5, 0x1

    move-object/from16 v9, p4

    goto/16 :goto_0

    .end local v5    # "headerText":Landroid/widget/TextView;
    .end local v9    # "header":Landroid/widget/LinearLayout;
    .end local v16    # "gd":Landroid/graphics/drawable/GradientDrawable;
    .end local v17    # "lists":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v19    # "selectedIndex":I
    .local v0, "headerText":Landroid/widget/TextView;
    .local v4, "dropdown":Landroid/widget/LinearLayout;
    .local v6, "gd":Landroid/graphics/drawable/GradientDrawable;
    .local v7, "header":Landroid/widget/LinearLayout;
    .local v10, "lists":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "selectedIndex":I
    :cond_2
    move-object v5, v0

    move-object v9, v7

    move-object v7, v4

    .end local v0    # "headerText":Landroid/widget/TextView;
    .end local v4    # "dropdown":Landroid/widget/LinearLayout;
    .end local v14    # "i":I
    .restart local v5    # "headerText":Landroid/widget/TextView;
    .local v7, "dropdown":Landroid/widget/LinearLayout;
    .restart local v9    # "header":Landroid/widget/LinearLayout;
    new-instance v0, Lcom/android/support/Menu$15;

    invoke-direct {v0, v1, v7, v8}, Lcom/android/support/Menu$15;-><init>(Lcom/android/support/Menu;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Switch(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V
    .locals 16
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "featNum"    # I
    .param p3, "featName"    # Ljava/lang/String;
    .param p4, "swiOn"    # Z

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v3, "container":Landroid/widget/LinearLayout;
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v5, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v8, 0xa

    const/16 v9, 0x14

    invoke-virtual {v5, v9, v8, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v8, "gd":Landroid/graphics/drawable/GradientDrawable;
    iget v10, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v10, v0, Lcom/android/support/Menu;->BTN_CORNER:F

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget v10, v0, Lcom/android/support/Menu;->BTN_BORDER_COLOR:I

    const/4 v11, 0x2

    invoke-virtual {v8, v11, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x1e

    invoke-virtual {v3, v10, v9, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v10, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v10, "txt":Landroid/widget/TextView;
    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v12, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v12, 0x41500000    # 13.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v4, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .local v12, "txtParams":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/Switch;

    iget-object v13, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v7, v13}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .local v7, "switchR":Landroid/widget/Switch;
    const/4 v13, 0x0

    invoke-virtual {v7, v13}, Landroid/widget/Switch;->setBackground(Landroid/graphics/drawable/Drawable;)V

    nop

    invoke-virtual {v7, v13}, Landroid/widget/Switch;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v13, "thumb":Landroid/graphics/drawable/GradientDrawable;
    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-direct {v0, v9}, Lcom/android/support/Menu;->dp(I)I

    move-result v14

    invoke-direct {v0, v9}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    invoke-virtual {v13, v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    invoke-virtual {v13, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v13, v11, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v6, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .local v6, "track":Landroid/graphics/drawable/StateListDrawable;
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v11, "trackOn":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v11, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-direct {v0, v9}, Lcom/android/support/Menu;->dp(I)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v11, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget v14, v0, Lcom/android/support/Menu;->ToggleON:I

    invoke-virtual {v11, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v14, "trackOff":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v14, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-direct {v0, v9}, Lcom/android/support/Menu;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v14, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget v4, v0, Lcom/android/support/Menu;->ToggleOFF:I

    invoke-virtual {v14, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const v4, 0x10100a0

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v6, v4, v11}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v4, -0x10100a0

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v6, v4, v14}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    nop

    invoke-virtual {v7, v13}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7, v6}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    move/from16 v4, p4

    invoke-static {v2, v1, v4}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v9, v0, Lcom/android/support/Menu;->mSpringListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v7, v9}, Landroid/widget/Switch;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v9, Lcom/android/support/Menu$9;

    invoke-direct {v9, v0, v2, v1, v7}, Lcom/android/support/Menu$9;-><init>(Lcom/android/support/Menu;Ljava/lang/String;ILandroid/widget/Switch;)V

    invoke-virtual {v7, v9}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v9, p1

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private TextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "text"    # Ljava/lang/String;

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "textView":Landroid/widget/TextView;
    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, p0, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x14

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private WebTextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3
    .param p1, "linLayout"    # Landroid/widget/LinearLayout;
    .param p2, "text"    # Ljava/lang/String;

    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .local v0, "wView":Landroid/webkit/WebView;
    const-string v1, "text/html"

    const-string v2, "utf-8"

    invoke-virtual {v0, p2, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/webkit/WebView;->setPadding(IIII)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/support/Menu;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/support/Menu;
    .param p1, "x1"    # Landroid/widget/LinearLayout;
    .param p2, "x2"    # Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/android/support/Menu;->Category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/support/Menu;[Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/support/Menu;
    .param p1, "x1"    # [Ljava/lang/String;
    .param p2, "x2"    # Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/support/Menu;)Z
    .locals 1
    .param p0, "x0"    # Lcom/android/support/Menu;

    invoke-direct {p0}, Lcom/android/support/Menu;->isViewCollapsed()Z

    move-result v0

    return v0
.end method

.method private convertDipToPixels(I)I
    .locals 2
    .param p1, "i"    # I

    int-to-float v0, p1

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private dp(I)I
    .locals 3
    .param p1, "i"    # I

    int-to-float v0, p1

    iget-object v1, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method private featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 17
    .param p1, "listFT"    # [Ljava/lang/String;
    .param p2, "linearLayout"    # Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    const/4 v1, 0x0

    .local v1, "subFeat":I
    move-object/from16 v7, p2

    .local v7, "llBak":Landroid/widget/LinearLayout;
    const/4 v2, 0x0

    move v8, v2

    move v2, v1

    move-object/from16 v1, p2

    .end local p2    # "linearLayout":Landroid/widget/LinearLayout;
    .local v1, "linearLayout":Landroid/widget/LinearLayout;
    .local v2, "subFeat":I
    .local v8, "i":I
    :goto_0
    array-length v3, v6

    if-ge v8, v3, :cond_9

    const/4 v3, 0x0

    .local v3, "switchedOn":Z
    aget-object v4, v6, v8

    .local v4, "feature":Ljava/lang/String;
    const-string v5, "_True"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    const-string v10, ""

    if-eqz v9, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v4, v5, v10}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move v9, v3

    goto :goto_1

    :cond_0
    move v9, v3

    .end local v3    # "switchedOn":Z
    .local v9, "switchedOn":Z
    :goto_1
    move-object v1, v7

    const-string v3, "CollapseAdd_"

    invoke-virtual {v4, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v1, v0, Lcom/android/support/Menu;->mCollapse:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v10}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_1
    const-string v3, "_"

    invoke-virtual {v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .local v11, "str":[Ljava/lang/String;
    const/4 v5, 0x0

    aget-object v12, v11, v5

    invoke-static {v12}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_3

    aget-object v12, v11, v5

    const-string v13, "-[0-9]*"

    invoke-virtual {v12, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    goto :goto_2

    :cond_2
    sub-int v10, v8, v2

    move v12, v10

    move v10, v2

    move v2, v12

    move-object v12, v4

    .local v10, "featNum":I
    goto :goto_3

    .end local v10    # "featNum":I
    :cond_3
    :goto_2
    aget-object v12, v11, v5

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .local v12, "featNum":I
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v14, v11, v5

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13, v10}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    move v10, v2

    move v2, v12

    move-object v12, v4

    .end local v4    # "feature":Ljava/lang/String;
    .local v2, "featNum":I
    .local v10, "subFeat":I
    .local v12, "feature":Ljava/lang/String;
    :goto_3
    invoke-virtual {v12, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .local v13, "strSplit":[Ljava/lang/String;
    aget-object v3, v13, v5

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v14, 0x3

    const/4 v15, 0x2

    const/16 v16, 0x1

    sparse-switch v4, :sswitch_data_0

    :cond_4
    goto/16 :goto_4

    :sswitch_0
    const-string v4, "Button"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x2

    goto/16 :goto_5

    :sswitch_1
    const-string v4, "CheckBox"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x8

    goto/16 :goto_5

    :sswitch_2
    const-string v4, "InputLValue"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x7

    goto/16 :goto_5

    :sswitch_3
    const-string v4, "RadioButton"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x9

    goto/16 :goto_5

    :sswitch_4
    const-string v4, "RichWebView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0xe

    goto/16 :goto_5

    :sswitch_5
    const-string v4, "Category"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0xc

    goto :goto_5

    :sswitch_6
    const-string v4, "RichTextView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0xd

    goto :goto_5

    :sswitch_7
    const-string v4, "ButtonOnOff"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x3

    goto :goto_5

    :sswitch_8
    const-string v4, "Spinner"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x4

    goto :goto_5

    :sswitch_9
    const-string v4, "Collapse"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0xa

    goto :goto_5

    :sswitch_a
    const-string v4, "InputText"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x5

    goto :goto_5

    :sswitch_b
    const-string v4, "SeekBar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_5

    :sswitch_c
    const-string v4, "InputValue"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x6

    goto :goto_5

    :sswitch_d
    const-string v4, "Toggle"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x0

    goto :goto_5

    :sswitch_e
    const-string v4, "ButtonLink"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0xb

    goto :goto_5

    :goto_4
    const/4 v3, -0x1

    :goto_5
    packed-switch v3, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    add-int/lit8 v10, v10, 0x1

    aget-object v3, v13, v16

    invoke-direct {v0, v1, v3}, Lcom/android/support/Menu;->WebTextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_1
    add-int/lit8 v10, v10, 0x1

    aget-object v3, v13, v16

    invoke-direct {v0, v1, v3}, Lcom/android/support/Menu;->TextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_2
    add-int/lit8 v10, v10, 0x1

    aget-object v3, v13, v16

    invoke-direct {v0, v1, v3}, Lcom/android/support/Menu;->Category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_3
    add-int/lit8 v10, v10, 0x1

    aget-object v3, v13, v16

    aget-object v4, v13, v15

    invoke-direct {v0, v1, v3, v4}, Lcom/android/support/Menu;->ButtonLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_4
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v3, v9}, Lcom/android/support/Menu;->Collapse(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_6

    :pswitch_5
    aget-object v3, v13, v16

    aget-object v4, v13, v15

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/support/Menu;->RadioButton(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_6
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/android/support/Menu;->CheckBox(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V

    goto/16 :goto_6

    :pswitch_7
    array-length v3, v13

    if-ne v3, v14, :cond_5

    aget-object v3, v13, v15

    aget-object v4, v13, v16

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-direct/range {v0 .. v5}, Lcom/android/support/Menu;->InputLNum(Landroid/widget/LinearLayout;ILjava/lang/String;J)V

    :cond_5
    array-length v0, v13

    if-ne v0, v15, :cond_6

    aget-object v3, v13, v16

    const-wide/16 v4, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/support/Menu;->InputLNum(Landroid/widget/LinearLayout;ILjava/lang/String;J)V

    goto :goto_6

    :cond_6
    move-object/from16 v0, p0

    goto :goto_6

    :pswitch_8
    array-length v3, v13

    if-ne v3, v14, :cond_7

    aget-object v3, v13, v15

    aget-object v4, v13, v16

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/support/Menu;->InputNum(Landroid/widget/LinearLayout;ILjava/lang/String;I)V

    :cond_7
    array-length v3, v13

    if-ne v3, v15, :cond_8

    aget-object v3, v13, v16

    invoke-direct {v0, v1, v2, v3, v5}, Lcom/android/support/Menu;->InputNum(Landroid/widget/LinearLayout;ILjava/lang/String;I)V

    goto :goto_6

    :pswitch_9
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v2, v3}, Lcom/android/support/Menu;->InputText(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    goto :goto_6

    :pswitch_a
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v3}, Lcom/android/support/Menu;->TextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    aget-object v3, v13, v16

    aget-object v4, v13, v15

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/support/Menu;->Spinner(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :pswitch_b
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/android/support/Menu;->ButtonOnOff(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V

    goto :goto_6

    :pswitch_c
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v2, v3}, Lcom/android/support/Menu;->Button(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    goto :goto_6

    :pswitch_d
    aget-object v3, v13, v16

    aget-object v4, v13, v15

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aget-object v5, v13, v14

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct/range {v0 .. v5}, Lcom/android/support/Menu;->SeekBar(Landroid/widget/LinearLayout;ILjava/lang/String;II)V

    goto :goto_6

    :pswitch_e
    aget-object v3, v13, v16

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/android/support/Menu;->Switch(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V

    nop

    .end local v9    # "switchedOn":Z
    .end local v11    # "str":[Ljava/lang/String;
    .end local v12    # "feature":Ljava/lang/String;
    .end local v13    # "strSplit":[Ljava/lang/String;
    :cond_8
    :goto_6
    add-int/lit8 v8, v8, 0x1

    move v2, v10

    goto/16 :goto_0

    .end local v8    # "i":I
    .end local v10    # "subFeat":I
    .local v2, "subFeat":I
    :cond_9
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x73d2c194 -> :sswitch_e
        -0x6a5c588c -> :sswitch_d
        -0x370e8c19 -> :sswitch_c
        -0x274065a5 -> :sswitch_b
        -0x22cfc409 -> :sswitch_a
        -0x21d27833 -> :sswitch_9
        -0x1440b607 -> :sswitch_8
        -0x6595922 -> :sswitch_7
        0x4f11a8e -> :sswitch_6
        0x6dd211e -> :sswitch_5
        0x1977177d -> :sswitch_4
        0x2e46a6ed -> :sswitch_3
        0x438c70af -> :sswitch_2
        0x5f7507c3 -> :sswitch_1
        0x77471352 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private isViewCollapsed()Z
    .locals 1

    iget-object v0, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private onTouchListener()Landroid/view/View$OnTouchListener;
    .locals 1

    new-instance v0, Lcom/android/support/Menu$8;

    invoke-direct {v0, p0}, Lcom/android/support/Menu$8;-><init>(Lcom/android/support/Menu;)V

    return-object v0
.end method


# virtual methods
.method native GetFeatureList()[Ljava/lang/String;
.end method

.method native Icon()Ljava/lang/String;
.end method

.method native IconWebViewData()Ljava/lang/String;
.end method

.method native Init(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;)V
.end method

.method native IsGameLibLoaded()Z
.end method

.method public SetWindowManagerActivity()V
    .locals 8

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/android/support/Menu;->POS_X:I

    iget v4, p0, Lcom/android/support/Menu;->POS_Y:I

    const v6, 0x2800108

    const/4 v7, -0x2

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v5, 0x2

    invoke-direct/range {v0 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIIIII)V

    iput-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/android/support/Menu;->POS_X:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/android/support/Menu;->POS_Y:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public SetWindowManagerWindowService()V
    .locals 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d2

    :goto_0
    move v4, v0

    .local v4, "iparams":I
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const v5, 0x4000008

    const/4 v6, -0x3

    const/4 v2, -0x2

    const/4 v3, -0x2

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v1, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/android/support/Menu;->POS_X:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/android/support/Menu;->POS_Y:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/support/Menu;->overlayRequired:Z

    return-void
.end method

.method native SettingsList()[Ljava/lang/String;
.end method

.method public ShowMenu()V
    .locals 4

    iget-object v0, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .local v0, "handler":Landroid/os/Handler;
    new-instance v1, Lcom/android/support/Menu$7;

    invoke-direct {v1, p0, v0}, Lcom/android/support/Menu$7;-><init>(Lcom/android/support/Menu;Landroid/os/Handler;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public setVisibility(I)V
    .locals 1
    .param p1, "view"    # I

    iget-object v0, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method
