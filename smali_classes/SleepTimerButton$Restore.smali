.class public final Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Restore;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SleepTimerButton.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
    .locals 0
    invoke-static {}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->restoreVolume()V
    return-void
.end method
