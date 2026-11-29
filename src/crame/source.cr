require "miniaudio"

# A `Source` is an abstract class representing any audio source that can be heard.
#
# Only supported formats for the audio source are MP3, FLAC, WAV, and OGG.
abstract class Crame::Source
  def finalize
    LibMiniaudio.sound_destroy @source
    LibMiniaudio.device_destroy @device
  end

  # Plays `self`.
  def play
    LibMiniaudio.sound_play @source
  end

  # Pauses `self`.
  def pause
    LibMiniaudio.sound_stop @source
  end

  # Stops `self`.
  def stop
    LibMiniaudio.sound_stop @source
    LibMiniaudio.sound_seek @source, 0
  end

  # Returns `true` if `self` can be played on loop, `false` otherwise.
  def looping? : Bool
    LibMiniaudio.sound_is_looping(@source) == 1
  end

  # Toggles whether `self` can be played on loop.
  def looping=(looping : Bool)
    LibMiniaudio.sound_set_looping @source, looping ? 1 : 0
  end

  # Returns `true` if `self` is currently playing, `false` otherwise.
  def playing? : Bool
    LibMiniaudio.sound_is_playing(@source) == 1
  end

  # Returns the volume of `self`.
  def volume : Float64
    LibMiniaudio.sound_get_volume @source
  end

  # Sets the volume of `self`.
  def volume=(volume : Float64)
    LibMiniaudio.sound_set_volume @source, volume
  end

  # Returns the pitch of `self`.
  def pitch : Float64
    LibMiniaudio.sound_get_pitch @source
  end

  # Sets the pitch of `self`.
  def pitch=(pitch : Float64)
    LibMiniaudio.sound_set_pitch @source, pitch
  end
end
