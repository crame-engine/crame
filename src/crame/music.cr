require "./source"
require "miniaudio"

# A `Music` is an ausio `Source` that is opened and streamed on demand.
#
# Useful and suitable for long audio files.
class Crame::Music < Crame::Source
  # Creates a new `Music` given its `path`.
  def initialize(path : String | Path)
    config = Miniaudio.device_config_init
    LibMiniaudio.device_create pointerof(config), out @device
    result = LibMiniaudio.sound_create @device, "#{path}", LibMiniaudio::SoundFlags[Stream, NoSpatialization], out @source
    raise File::NotFoundError.new("Music not found", file: path) if result != LibMiniaudio::Result::Success
  end

  # Returns the duration of `self`.
  def duration : Time::Span
    LibMiniaudio.sound_get_duration_seconds(@source).seconds
  end

  # Seeks the cursor on `self` to the given `position`.
  def seek(position : Time::Span)
    LibMiniaudio.sound_seek @source, position.total_milliseconds
  end

  # Returns the actual position of the cursor on `self`.
  def tell : Time::Span
    LibMiniaudio.sound_get_cursor_seconds(@source).seconds
  end
end
