require "./source"
require "miniaudio"

class Crame::Music < Crame::Source
  def initialize(path : String | Path)
    config = Miniaudio.device_config_init
    LibMiniaudio.device_create pointerof(config), out @device
    result = LibMiniaudio.sound_create @device, "#{path}", LibMiniaudio::SoundFlags[Stream, NoSpatialization], out @source
    raise File::NotFoundError.new("Music not found", file: path) if result != LibMiniaudio::Result::Success
  end

  def duration : Time::Span
    LibMiniaudio.sound_get_duration_seconds(@source).seconds
  end

  def seek(position : Time::Span)
    LibMiniaudio.sound_seek @source, position.total_milliseconds
  end

  def tell : Time::Span
    LibMiniaudio.sound_get_cursor_seconds(@source).seconds
  end
end
