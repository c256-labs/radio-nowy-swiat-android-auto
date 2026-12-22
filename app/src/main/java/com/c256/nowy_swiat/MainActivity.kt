package com.c256.nowy_swiat

import android.app.Activity
import android.content.ComponentName
import android.graphics.Color
import android.os.Bundle
import android.view.Gravity
import android.widget.Button
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import android.os.Handler
import android.os.Looper
import androidx.media3.common.MediaItem
import androidx.media3.common.Player
import androidx.media3.session.MediaController
import androidx.media3.session.SessionToken
import com.google.common.util.concurrent.ListenableFuture

class MainActivity : Activity() {
    private lateinit var title: TextView
    private lateinit var status: TextView
    private lateinit var toggle: Button
    private var controllerFuture: ListenableFuture<MediaController>? = null
    private val controller: MediaController?
        get() = controllerFuture?.takeIf { it.isDone }?.get()

    private val listener = object : Player.Listener {
        override fun onEvents(player: Player, events: Player.Events) = render()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val pad = (24 * resources.displayMetrics.density).toInt()
        title = TextView(this).apply {
            textSize = 22f
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
            setPadding(0, pad, 0, pad / 3)
        }
        status = TextView(this).apply {
            textSize = 16f
            setTextColor(Color.LTGRAY)
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, pad)
        }
        toggle = Button(this).apply {
            textSize = 20f
            isEnabled = false
            setOnClickListener { togglePlayback() }
        }
        val artwork = ImageView(this).apply {
            setImageResource(R.drawable.station)
            adjustViewBounds = true
        }
        setContentView(LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(pad, pad, pad, pad)
            setBackgroundColor(Color.rgb(20, 24, 38))
            addView(artwork, LinearLayout.LayoutParams(pad * 10, pad * 10))
            addView(title)
            addView(status)
            addView(toggle, LinearLayout.LayoutParams(pad * 8, LinearLayout.LayoutParams.WRAP_CONTENT))
        })
        render()
    }

    override fun onStart() {
        super.onStart()
        val token = SessionToken(this, ComponentName(this, RadioService::class.java))
        controllerFuture = MediaController.Builder(this, token).buildAsync().also { future ->
            future.addListener({
                controller?.addListener(listener)
                render()
            }, Handler(Looper.getMainLooper())::post)
        }
    }

    override fun onStop() {
        controllerFuture?.let { MediaController.releaseFuture(it) }
        controllerFuture = null
        super.onStop()
    }

    private fun togglePlayback() {
        val c = controller ?: return
        if (c.playWhenReady) {
            c.pause()
        } else {
            if (c.mediaItemCount == 0) c.setMediaItem(MediaItem.Builder().setMediaId(Station.MEDIA_ID).build())
            c.prepare()
            c.play()
        }
    }

    private fun render() {
        val c = controller
        title.text = c?.mediaMetadata?.title ?: Station.NAME
        toggle.isEnabled = c != null
        val wantsToPlay = c?.playWhenReady == true
        toggle.setText(if (wantsToPlay) R.string.stop else R.string.play)
        status.setText(
            when {
                c == null || !wantsToPlay -> R.string.status_stopped
                c.isPlaying -> R.string.status_playing
                c.playerError != null -> R.string.status_retrying
                else -> R.string.status_connecting
            }
        )
    }
}
