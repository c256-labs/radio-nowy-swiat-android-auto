package com.c256.nowy_swiat

import android.content.Context
import android.net.Uri
import androidx.media3.common.MediaItem
import androidx.media3.common.MediaMetadata

object Station {
    const val ROOT_ID = "root"
    const val MEDIA_ID = "rns"
    const val NAME = "Radio Nowy Świat"
    private const val STREAM_URL = "https://stream.nowyswiat.online/aac"

    fun root(): MediaItem = MediaItem.Builder()
        .setMediaId(ROOT_ID)
        .setMediaMetadata(
            MediaMetadata.Builder()
                .setTitle(NAME)
                .setIsBrowsable(true)
                .setIsPlayable(false)
                .setMediaType(MediaMetadata.MEDIA_TYPE_FOLDER_RADIO_STATIONS)
                .build()
        )
        .build()

    /** The playable station; [nowPlaying] is the current song from the stream's ICY metadata. */
    fun item(context: Context, nowPlaying: String? = null): MediaItem = MediaItem.Builder()
        .setMediaId(MEDIA_ID)
        .setUri(STREAM_URL)
        .setMediaMetadata(
            MediaMetadata.Builder()
                .setTitle(nowPlaying ?: NAME)
                .setArtist(if (nowPlaying != null) NAME else null)
                .setStation(NAME)
                .setArtworkUri(Uri.parse("android.resource://${context.packageName}/${R.drawable.station}"))
                .setIsBrowsable(false)
                .setIsPlayable(true)
                .setMediaType(MediaMetadata.MEDIA_TYPE_RADIO_STATION)
                .build()
        )
        .build()
}
