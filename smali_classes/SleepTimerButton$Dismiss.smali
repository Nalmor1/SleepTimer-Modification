.class public Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnClickListener;
.source "SleepTimerButton.java"

.field public final dlg:Landroid/app/Dialog;


.method public constructor <init>(Landroid/app/Dialog;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;->dlg:Landroid/app/Dialog;
    return-void
.end method

.method public run()V
    .locals 1
    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;->dlg:Landroid/app/Dialog;
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;->dlg:Landroid/app/Dialog;
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    return-void
.end method
