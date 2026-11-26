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
end
