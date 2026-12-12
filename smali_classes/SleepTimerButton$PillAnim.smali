.class public final Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;
.super Landroid/animation/AnimatorListenerAdapter;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "SleepTimerButton.java"

.field public bar:Landroid/view/View;
.field public content:Landroid/view/View;
.field public base:I
.field public h:I
.field public show:Z

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result v0
    iget-boolean v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->show:Z
    if-nez v1, :cond_p
    const/high16 v1, 0x3f800000
    sub-float/2addr v1, v0
    move v0, v1

    :cond_p
    iget v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->h:I
    int-to-float v2, v1
    const/high16 v3, 0x3f800000
    sub-float/2addr v3, v0
    mul-float/2addr v3, v2
    iget-object v4, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->bar:Landroid/view/View;
    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationY(F)V

    iget-object v4, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->content:Landroid/view/View;
    if-eqz v4, :cond_ret
    mul-float/2addr v2, v0
    float-to-int v2, v2
    iget v3, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->base:I
    add-int/2addr v3, v2
    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I
    move-result v5
    invoke-virtual {v4}, Landroid/view/View;->getPaddingTop()I
    move-result v6
    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I
    move-result v7
    invoke-virtual {v4, v5, v6, v7, v3}, Landroid/view/View;->setPadding(IIII)V
    :cond_ret
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget-boolean v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->show:Z
    if-nez v0, :cond_ret
    sget-boolean v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z
    if-eqz v0, :cond_ret

    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->bar:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :cond_pad
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_pad
    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->content:Landroid/view/View;
    if-eqz v0, :cond_clear
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I
    move-result v1
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I
    move-result v2
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I
    move-result v3
    iget v4, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$PillAnim;->base:I
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    :cond_clear
    const/4 v0, 0x0
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pill:Landroid/view/View;
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->pillText:Landroid/widget/TextView;
    sput-object v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->anim:Landroid/animation/ValueAnimator;
    sput-boolean v0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->hiding:Z

    :cond_ret
    return-void
.end method
