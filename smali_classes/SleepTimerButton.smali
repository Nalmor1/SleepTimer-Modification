.class public final Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;
.super Ljava/lang/Object;
.source "SleepTimerButton.java"

.field public static deadlineMs:J
.field public static handler:Landroid/os/Handler;
.field public static mode:I
.field public static origVol:I
.field public static anim:Landroid/animation/ValueAnimator;
.field public static pillActivity:Landroid/app/Activity;
.field public static hiding:Z
.field public static pillH:I
.field public static pill:Landroid/view/View;
.field public static pillText:Landroid/widget/TextView;
.field public static savedPad:I
.field public static selected:I
.field public static tickRunnable:Ljava/lang/Runnable;

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static dp(Landroid/content/Context;I)I
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    int-to-float v1, p1
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method public static initializeLegacyButton(Landroid/view/View;)V
    .locals 10

    :try_start_0
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->restoreSaved()V

    sget-object v0, Lapp/morphe/extension/youtube/settings/Settings;->SLEEP_TIMER_BUTTON:Lapp/morphe/extension/shared/settings/BooleanSetting;
    invoke-virtual {v0}, Lapp/morphe/extension/shared/settings/BooleanSetting;->get()Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :cond_end

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v3, "player_additional_view_container"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_end

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroid/widget/LinearLayout;
    if-eqz v4, :cond_end
    check-cast v3, Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    :loop
    add-int/lit8 v4, v4, -0x1
    if-ltz v4, :cond_add
    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v5
    const-string v6, "morphe_sleep_timer_button"
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :loop
    return-void

    :cond_add
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const-string v5, "morphe_sleep_timer_button"
    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const-string v5, "yt_fill_moon_z_black_24"
    const-string v6, "drawable"
    invoke-virtual {v1, v5, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :cond_noicon
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V
    :cond_noicon

    const/4 v5, -0x1
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual {v4, v5, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v5, 0xc
    invoke-static {v0, v5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v5
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    const-string v5, "Таймер сна"
    invoke-virtual {v4, v5}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v5, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Click;
    invoke-direct {v5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Click;-><init>()V
    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v5, 0x30
    invoke-static {v0, v5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v5
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_end
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void

    :catch_0
    move-exception v0
    return-void
.end method

.method public static showMenu(Landroid/content/Context;)V
    .locals 14

    const-string v0, "Theme.Translucent.NoTitleBar"
    const-string v1, "style"
    const-string v2, "android"
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5

    new-instance v0, Landroid/app/Dialog;
    invoke-direct {v0, p0, v5}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    new-instance v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;
    invoke-direct {v2, p0}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;-><init>(Landroid/content/Context;)V
    iput-object v0, v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->dlg:Landroid/app/Dialog;
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v2, v1}, Landroid/view/View;->setClickable(Z)V

    const/16 v3, 0x10
    invoke-static {p0, v3}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v3
    const/4 v4, 0x0
    const/16 v9, 0x8
    invoke-static {p0, v9}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v9
    invoke-virtual {v2, v4, v4, v4, v9}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v6, -16777216
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    int-to-float v6, v3
    const/16 v7, 0x8
    new-array v7, v7, [F
    const/4 v8, 0x0
    aput v6, v7, v8
    const/4 v8, 0x1
    aput v6, v7, v8
    const/4 v8, 0x2
    aput v6, v7, v8
    const/4 v8, 0x3
    aput v6, v7, v8
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
    invoke-virtual {v2, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/view/View;
    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v8, -11184811
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/4 v9, 0x2
    invoke-static {p0, v9}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v9
    int-to-float v8, v9
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/16 v8, 0x28
    invoke-static {p0, v8}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v8
    const/4 v9, 0x4
    invoke-static {p0, v9}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v9
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v10, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    iput v1, v10, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    const/16 v8, 0x8
    invoke-static {p0, v8}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v8
    const/4 v9, 0x0
    invoke-static {p0, v9}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v9
    invoke-virtual {v10, v4, v8, v4, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v2, v6, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x8
    new-array v6, v6, [Ljava/lang/String;
    const-string v7, "Отключено"
    aput-object v7, v6, v4
    const-string v7, "10 минут"
    aput-object v7, v6, v1
    const/4 v8, 0x2
    const-string v7, "15 минут"
    aput-object v7, v6, v8
    const/4 v8, 0x3
    const-string v7, "20 минут"
    aput-object v7, v6, v8
    const/4 v8, 0x4
    const-string v7, "30 минут"
    aput-object v7, v6, v8
    const/4 v8, 0x5
    const-string v7, "45 минут"
    aput-object v7, v6, v8
    const/4 v8, 0x6
    const-string v7, "1 час"
    aput-object v7, v6, v8
    const/4 v8, 0x7
    const-string v7, "По окончании видео"
    aput-object v7, v6, v8

    const/4 v7, 0x0
    :loop
    const/16 v8, 0x8
    if-ge v7, v8, :loop_end
    aget-object v10, v6, v7
    const/4 v11, 0x0
    const/4 v12, 0x7
    if-ne v7, v12, :nosub
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->endText()Ljava/lang/String;
    move-result-object v11
    :nosub
    const/4 v12, 0x0
    sget v13, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->selected:I
    if-ne v13, v7, :notsel
    const/4 v12, 0x1
    :notsel
    move-object v8, p0
    move-object v9, v0
    move v13, v7
    invoke-static/range {v8 .. v13}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->buildRow(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ZI)Landroid/view/View;
    move-result-object v8
    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    add-int/lit8 v7, v7, 0x1
    goto :loop
    :loop_end

    new-instance v8, Landroid/widget/ScrollView;
    invoke-direct {v8, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v8, v4}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V
    invoke-virtual {v8, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    iput-object v8, v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->scroll:Landroid/view/View;
    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/FrameLayout;
    invoke-direct {v9, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const v10, -1728053248
    invoke-virtual {v9, v10}, Landroid/view/View;->setBackgroundColor(I)V
    new-instance v10, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;
    invoke-direct {v10, v0}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;-><init>(Landroid/app/Dialog;)V
    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v11, -0x1
    const/4 v12, -0x2
    const/16 v13, 0x50
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v10, v11, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/16 v13, 0x8
    invoke-static {p0, v13}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v13
    invoke-virtual {v10, v13, v4, v13, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v9, v2, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v0, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v10
    invoke-virtual {v10, v11, v11}, Landroid/view/Window;->setLayout(II)V

    const/high16 v12, 0x45400000
    invoke-virtual {v2, v12}, Landroid/view/View;->setTranslationY(F)V
    new-instance v12, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Slide;
    invoke-direct {v12, v2}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Slide;-><init>(Landroid/view/View;)V
    invoke-virtual {v2, v12}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    return-void
.end method

.method public static endText()Ljava/lang/String;
    .locals 6
    invoke-static {}, Lapp/morphe/extension/youtube/patches/VideoInformation;->getVideoLength()J
    move-result-wide v0
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-gtz v4, :cond_ok
    const/4 v0, 0x0
    return-object v0
    :cond_ok
    invoke-static {}, Lapp/morphe/extension/youtube/patches/VideoInformation;->getVideoTime()J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/32 v2, 0xea5f
    add-long/2addr v0, v2
    const-wide/32 v2, 0xea60
    div-long/2addr v0, v2
    long-to-int v0, v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v0, " мин."
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static buildRow(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ZI)Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x10
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    invoke-static {p0, v2}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v3
    const/4 v4, 0x0
    invoke-static {p0, v4}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v4
    invoke-virtual {v0, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V
    const/16 v5, 0x30
    invoke-static {p0, v5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v5
    invoke-virtual {v0, v5}, Landroid/view/View;->setMinimumHeight(I)V

    new-instance v5, Landroid/widget/TextView;
    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v6, ""
    if-eqz p4, :cond_nock
    const-string v6, "\u2713"
    :cond_nock
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v6, -0x1
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v7, 0x41a00000
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v7, 0x11
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V
    const/16 v7, 0x24
    invoke-static {p0, v7}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v7
    const/4 v8, -0x2
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v9, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v5, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v7, 0x1
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Landroid/widget/TextView;
    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v8, 0x41800000
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V
    const-string v8, "sans-serif-medium"
    invoke-static {v8, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v8
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_nosub
    new-instance v7, Landroid/widget/TextView;
    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v7, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v8, -5592406
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v8, 0x41500000
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V
    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :cond_nosub

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;
    invoke-direct {v7, p0, p1, p5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;-><init>(Landroid/content/Context;Landroid/app/Dialog;I)V
    invoke-virtual {v0, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v0
.end method

.method public static handle(Landroid/content/Context;I)V
    .locals 2

    if-nez p1, :cond_1
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->cancel()V
    return-void

    :cond_1
    const/4 v0, 0x7
    if-ne p1, v0, :cond_2
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->startEndOfVideo()V
    return-void

    :cond_2
    const/16 v0, 0xa
    const/4 v1, 0x1
    if-ne p1, v1, :cond_3
    goto :cond_go
    :cond_3
    const/16 v0, 0xf
    const/4 v1, 0x2
    if-ne p1, v1, :cond_4
    goto :cond_go
    :cond_4
    const/16 v0, 0x14
    const/4 v1, 0x3
    if-ne p1, v1, :cond_5
    goto :cond_go
    :cond_5
    const/16 v0, 0x1e
    const/4 v1, 0x4
    if-ne p1, v1, :cond_6
    goto :cond_go
    :cond_6
    const/16 v0, 0x2d
    const/4 v1, 0x5
    if-ne p1, v1, :cond_7
    goto :cond_go
    :cond_7
    const/16 v0, 0x3c

    :cond_go
    invoke-static {v0, p1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->startMinutes(II)V
    return-void
.end method

.method public static startMinutes(II)V
    .locals 5
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->restoreVolume()V
    const/4 v0, 0x1
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->mode:I
    sput p1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->selected:I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v1
    mul-int/lit8 v0, p0, 0x3c
    mul-int/lit16 v0, v0, 0x3e8
    int-to-long v3, v0
    add-long/2addr v1, v3
    sput-wide v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->deadlineMs:J
    const-wide/16 v0, 0x0
    invoke-static {v0, v1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->schedule(J)V
    return-void
.end method

.method public static startEndOfVideo()V
    .locals 2
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->restoreVolume()V
    const/4 v0, 0x2
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->mode:I
    const/4 v0, 0x7
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->selected:I
    const-wide/16 v0, 0x0
    invoke-static {v0, v1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->schedule(J)V
    return-void
.end method

.method public static cancel()V
    .locals 2
    const/4 v0, 0x0
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->mode:I
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->selected:I
    sget-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->handler:Landroid/os/Handler;
    if-eqz v0, :cond_h
    sget-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->tickRunnable:Ljava/lang/Runnable;
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :cond_h
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hidePill()V
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->restoreVolume()V
    return-void
.end method

.method public static schedule(J)V
    .locals 4

    sget-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->handler:Landroid/os/Handler;
    if-nez v0, :cond_have

    new-instance v0, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->handler:Landroid/os/Handler;

    new-instance v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Tick;
    invoke-direct {v1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Tick;-><init>()V
    sput-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->tickRunnable:Ljava/lang/Runnable;

    :cond_have
    sget-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->tickRunnable:Ljava/lang/Runnable;
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public static tick()V
    .locals 8

    sget v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->mode:I
    if-eqz v0, :cond_ret

    const/4 v1, 0x1
    if-ne v0, v1, :cond_end

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    sget-wide v4, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->deadlineMs:J
    sub-long/2addr v4, v2
    goto :cond_have

    :cond_end
    invoke-static {}, Lapp/morphe/extension/youtube/patches/VideoInformation;->getVideoLength()J
    move-result-wide v2
    const-wide/16 v4, 0x0
    cmp-long v6, v2, v4
    if-gtz v6, :cond_len
    const-wide/16 v2, 0x3e8
    invoke-static {v2, v3}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->schedule(J)V
    return-void

    :cond_len
    invoke-static {}, Lapp/morphe/extension/youtube/patches/VideoInformation;->getVideoTime()J
    move-result-wide v4
    sub-long/2addr v2, v4
    const-wide/16 v4, 0x320
    sub-long v4, v2, v4

    :cond_have
    const-wide/16 v6, 0x0
    cmp-long v0, v4, v6
    if-gtz v0, :cond_notyet
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->fire()V
    return-void

    :cond_notyet
    invoke-static {v4, v5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->fade(J)V
    invoke-static {v4, v5}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->formatRemaining(J)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->showPill(Ljava/lang/String;)V

    const-wide/16 v6, 0x2710
    cmp-long v0, v4, v6
    const-wide/16 v2, 0x3e8
    if-gtz v0, :cond_sched
    const-wide/16 v2, 0x1f4
    :cond_sched
    invoke-static {v2, v3}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->schedule(J)V

    :cond_ret
    return-void
.end method

.method public static fire()V
    .locals 4
    const/4 v0, 0x0
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->mode:I
    sput v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->selected:I
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hidePill()V
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pauseVideo()V
    sget-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->handler:Landroid/os/Handler;
    if-eqz v0, :cond_ret
    new-instance v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Restore;
    invoke-direct {v1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Restore;-><init>()V
    const-wide/16 v2, 0x5dc
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :cond_ret
    return-void
.end method

.method public static fade(J)V
    .locals 8

    const-wide/16 v0, 0x2710
    cmp-long v2, p0, v0
    if-gtz v2, :cond_ret

    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;
    move-result-object v2
    if-eqz v2, :cond_ret
    const-string v3, "audio"
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Landroid/media/AudioManager;

    sget v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->origVol:I
    if-nez v2, :cond_have
    const/4 v3, 0x3
    invoke-virtual {v7, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I
    move-result v3
    add-int/lit8 v2, v3, 0x1
    sput v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->origVol:I
    invoke-static {v3}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->saveVol(I)V
    :cond_have
    add-int/lit8 v2, v2, -0x1
    int-to-long v3, v2
    mul-long/2addr v3, p0
    const-wide/16 v5, 0x2710
    div-long/2addr v3, v5
    long-to-int v3, v3
    const/4 v4, 0x3
    const/4 v5, 0x0
    invoke-virtual {v7, v4, v3, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :cond_ret
    return-void

    :catch_0
    move-exception v0
    return-void
.end method

.method public static restoreVolume()V
    .locals 4

    sget v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->origVol:I
    if-eqz v0, :cond_ret
    add-int/lit8 v0, v0, -0x1
    const/4 v1, 0x0
    sput v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->origVol:I

    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :cond_ret
    const-string v2, "audio"
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/media/AudioManager;
    const/4 v2, 0x3
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v0, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->clearVol()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :cond_ret
    return-void

    :catch_0
    move-exception v0
    return-void
.end method

.method public static pauseVideo()V
    .locals 4

    invoke-static {}, Lapp/morphe/extension/youtube/shared/VideoState;->getCurrent()Lapp/morphe/extension/youtube/shared/VideoState;
    move-result-object v0
    sget-object v1, Lapp/morphe/extension/youtube/shared/VideoState;->PAUSED:Lapp/morphe/extension/youtube/shared/VideoState;
    if-ne v0, v1, :cond_notpaused
    return-void
    :cond_notpaused
    sget-object v1, Lapp/morphe/extension/youtube/shared/VideoState;->ENDED:Lapp/morphe/extension/youtube/shared/VideoState;
    if-ne v0, v1, :cond_go
    return-void
    :cond_go

    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :cond_ctx
    return-void

    :cond_ctx
    const-string v1, "audio"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/media/AudioManager;

    const/16 v2, 0x7f
    const/4 v3, 0x0
    new-instance v0, Landroid/view/KeyEvent;
    invoke-direct {v0, v3, v2}, Landroid/view/KeyEvent;-><init>(II)V
    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    const/4 v3, 0x1
    new-instance v0, Landroid/view/KeyEvent;
    invoke-direct {v0, v3, v2}, Landroid/view/KeyEvent;-><init>(II)V
    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void

    :catch_0
    move-exception v0
    return-void
.end method

.method public static formatRemaining(J)Ljava/lang/String;
    .locals 6

    const-wide/32 v0, 0xea60
    cmp-long v2, p0, v0
    if-ltz v2, :cond_sec

    const-wide/32 v2, 0xea5f
    add-long/2addr v2, p0
    div-long/2addr v2, v0
    long-to-int v2, v2
    const-string v3, " мин."
    goto :cond_build

    :cond_sec
    const-wide/16 v2, 0x3e7
    add-long/2addr v2, p0
    const-wide/16 v4, 0x3e8
    div-long/2addr v2, v4
    long-to-int v2, v2
    const-string v3, " с"

    :cond_build
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Ещё "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static showPill(Ljava/lang/String;)V
    .locals 11

    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :cond_act
    return-void

    :cond_act
    sget-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillActivity:Landroid/app/Activity;
    if-eq v1, v0, :cond_same
    sget-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->anim:Landroid/animation/ValueAnimator;
    if-eqz v1, :cond_nocancel
    const/4 v2, 0x0
    sput-boolean v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    invoke-virtual {v1}, Landroid/animation/Animator;->cancel()V
    :cond_nocancel
    const/4 v1, 0x0
    sput-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    sput-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillText:Landroid/widget/TextView;
    sput-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->anim:Landroid/animation/ValueAnimator;
    sput-boolean v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillActivity:Landroid/app/Activity;
    :cond_same
    sget-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    if-eqz v1, :cond_new
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    if-nez v2, :cond_set

    :cond_new
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    const v2, -16777216
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v3, 0x18
    invoke-static {v0, v3}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v3

    new-instance v4, Landroid/widget/ImageView;
    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v6
    const-string v7, "yt_fill_moon_z_black_24"
    const-string v8, "drawable"
    invoke-virtual {v5, v7, v8, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :cond_noicon
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V
    :cond_noicon
    const/4 v5, -0x1
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual {v4, v5, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    const/16 v6, 0x10
    invoke-static {v0, v6}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v6
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v6, 0x41500000
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v6, 0x0
    const/4 v7, 0x1
    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, -0x2
    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 v8, 0x4
    invoke-static {v0, v8}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->dp(Landroid/content/Context;I)I
    move-result v8
    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v1, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    sput-object v4, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillText:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v6, -0x1
    const/16 v7, 0x50
    invoke-direct {v5, v6, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v8
    invoke-virtual {v8}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v8
    check-cast v8, Landroid/view/ViewGroup;

    const v9, 0x1020002
    invoke-virtual {v0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v9
    if-eqz v9, :cond_nocontent
    invoke-virtual {v9}, Landroid/view/View;->getPaddingBottom()I
    move-result v6
    sput v6, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->savedPad:I
    :cond_nocontent
    sput v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillH:I
    int-to-float v6, v3
    invoke-virtual {v1, v6}, Landroid/view/View;->setTranslationY(F)V
    const/4 v6, 0x0
    sput-boolean v6, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z

    invoke-virtual {v8, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    sput-object v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    const/4 v6, 0x1
    invoke-static {v6}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->startAnim(Z)V

    :cond_set
    sget-boolean v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    if-eqz v2, :cond_txt
    const/4 v2, 0x0
    sput-boolean v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    const/4 v2, 0x1
    invoke-static {v2}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->startAnim(Z)V
    :cond_txt
    sget-object v2, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillText:Landroid/widget/TextView;
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void

    :catch_0
    move-exception v0
    return-void
.end method

.method public static hidePill()V
    .locals 2
    sget-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    if-eqz v0, :cond_ret
    sget-boolean v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    if-nez v1, :cond_ret
    const/4 v1, 0x1
    sput-boolean v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    const/4 v1, 0x0
    invoke-static {v1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->startAnim(Z)V
    :cond_ret
    return-void
.end method

.method public static startAnim(Z)V
    .locals 8

    sget-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    if-eqz v0, :cond_ret
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-nez v2, :cond_ok
    const/4 v0, 0x0
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillText:Landroid/widget/TextView;
    const/4 v0, 0x0
    sput-boolean v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    return-void

    :cond_ok
    check-cast v1, Landroid/view/ViewGroup;
    const v2, 0x1020002
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2

    sget-object v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->anim:Landroid/animation/ValueAnimator;
    if-eqz v3, :cond_noprev
    invoke-virtual {v3}, Landroid/animation/Animator;->cancel()V
    :cond_noprev

    new-instance v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;
    invoke-direct {v3}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;-><init>()V
    iput-object v0, v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->bar:Landroid/view/View;
    iput-object v2, v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->content:Landroid/view/View;
    sget v4, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->savedPad:I
    iput v4, v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->base:I
    sget v4, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillH:I
    iput v4, v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->h:I
    iput-boolean p0, v3, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->show:Z

    const/4 v4, 0x2
    new-array v4, v4, [F
    const/4 v5, 0x0
    const/4 v6, 0x0
    aput v6, v4, v5
    const/4 v5, 0x1
    const/high16 v6, 0x3f800000
    aput v6, v4, v5
    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v4
    const-wide/16 v5, 0x190
    invoke-virtual {v4, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    new-instance v5, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v5}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    invoke-virtual {v4, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    invoke-virtual {v4, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    sput-object v4, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->anim:Landroid/animation/ValueAnimator;
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->start()V
    :cond_ret
    return-void
.end method

.method public static saveVol(I)V
    .locals 3
    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :cond_ret
    const-string v1, "morphe_sleep_timer"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "vol"
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :cond_ret
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public static clearVol()V
    .locals 3
    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :cond_ret
    const-string v1, "morphe_sleep_timer"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "vol"
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :cond_ret
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public static restoreSaved()V
    .locals 5
    sget v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->mode:I
    if-nez v0, :cond_done
    :try_start_0
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :cond_ret
    const-string v1, "morphe_sleep_timer"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "vol"
    const/4 v3, -0x1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    if-ltz v3, :cond_ret
    const-string v1, "audio"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/media/AudioManager;
    const/4 v1, 0x3
    const/4 v2, 0x0
    invoke-virtual {v4, v1, v3, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->clearVol()V
    :cond_ret
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :cond_done
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
