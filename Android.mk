LOCAL_SDL2_PATH := $(call my-dir)

#include $(LOCAL_SDL2_PATH)/SDL2/Android.mk
include $(LOCAL_SDL2_PATH)/SDL2-2.0.12/Android.mk
include $(LOCAL_SDL2_PATH)/SDL2_mixer/Android.mk
include $(LOCAL_SDL2_PATH)/SDL2_net/Android.mk
include $(LOCAL_SDL2_PATH)/SDL2_image/Android.mk
include $(LOCAL_SDL2_PATH)/fluidsynth-lite/src/Android.mk

ifeq ($(SDL3_ENABLED),1)
include $(LOCAL_SDL2_PATH)/SDL-3.x/Android.mk
ifeq ($(SDL3_MIXER_ENABLED),1)
# Built-in decoders only (WAV, FLAC, OGG, MP3); set every option, SDL2_mixer's makefile already set some of the same names
SUPPORT_WAV := true
SUPPORT_FLAC_DRFLAC := true
SUPPORT_VORBIS_STB := true
SUPPORT_MP3_DRMP3 := true
SUPPORT_FLAC_LIBFLAC := false
SUPPORT_VORBIS_LIBVORBIS := false
SUPPORT_VORBIS_LIBTREMOR := false
SUPPORT_MP3_MPG123 := false
SUPPORT_WAVPACK := false
SUPPORT_GME := false
SUPPORT_MOD_XMP := false
SUPPORT_MID_TIMIDITY := false
SUPPORT_OPUS := false
VORBIS_LIBRARY_PATH :=
include $(LOCAL_SDL2_PATH)/SDL3_mixer/Android.mk
endif
endif

SDL_INCLUDE_PATHS = $(LOCAL_SDL2_PATH) $(LOCAL_SDL2_PATH)/SDL2-2.0.12/include  $(LOCAL_SDL2_PATH)/SDL2_mixer  $(LOCAL_SDL2_PATH)/SDL2_net  $(LOCAL_SDL2_PATH)/SDL2_image
SDL3_INCLUDE_PATHS = $(LOCAL_SDL2_PATH)/SDL-3.x/include  $(LOCAL_SDL2_PATH)/SDL2_mixer  $(LOCAL_SDL2_PATH)/SDL2_net  $(LOCAL_SDL2_PATH)/SDL2_image
