require "miniaudio"

abstract class Crame::Source
  def finalize
    LibMiniaudio.sound_destroy @source
    LibMiniaudio.device_destroy @device
  end

  def play
    LibMiniaudio.sound_play @source
  end

  def pause
    LibMiniaudio.sound_stop @source
  end

  def stop
    LibMiniaudio.sound_stop @source
    LibMiniaudio.sound_seek @source, 0
  end

  def looping? : Bool
    LibMiniaudio.sound_is_looping(@source) == 1
  end

  def looping=(looping : Bool)
    LibMiniaudio.sound_set_looping @source, looping ? 1 : 0
  end

  def playing? : Bool
    LibMiniaudio.sound_is_playing(@source) == 1
  end

  def volume : Float64
    LibMiniaudio.sound_get_volume @source
  end

  def volume=(volume : Float64)
    LibMiniaudio.sound_set_volume @source, volume
  end

  def pitch : Float64
    LibMiniaudio.sound_get_pitch @source
  end

  def pitch=(pitch : Float64)
    LibMiniaudio.sound_set_pitch @source, pitch
  end
end
