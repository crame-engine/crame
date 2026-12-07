require "./source"
require "./device"
require "miniaudio"

# A `Music` is an ausio `Source` that is opened and streamed on demand.
#
# Useful and suitable for long audio files.
class Crame::Music < Crame::Source
  # Creates a new `Music` given its `path`.
  def initialize(path : String | Path)
    result = LibMiniaudio.sound_create Device.instance.device, "#{path}", LibMiniaudio::SoundFlags[Stream, NoSpatialization], out @source
    raise File::NotFoundError.new("Music not found", file: path) if result != LibMiniaudio::Result::Success
  end

  # Returns the duration of `self`.
  def duration : Time::Span
    LibMiniaudio.sound_get_duration_seconds(@source).seconds
  end

  # Sets the new loop point where the music will loop on.
  def loop_point=(loop_point : Range(Time::Span, Time::Span))
    LibMiniaudio.sound_set_loop_point @source, loop_point.begin.total_seconds, loop_point.end.total_seconds
  end

  # :ditto:
  def loop_point=(loop_point : Range(Time::Span, Nil))
    raise ArgumentError.new("loop_point parameter must not be exclusive") if loop_point.exclusive?

    LibMiniaudio.sound_set_loop_point @source, loop_point.begin.total_seconds, (duration + 1.milliseconds).total_seconds
  end

  # :ditto:
  def loop_point=(loop_point : Range(Nil, Time::Span))
    LibMiniaudio.sound_set_loop_point @source, 0, loop_point.end.total_seconds
  end

  # Returns the defined loop point.
  def loop_point : Range(Time::Span, Time::Span)
    LibMiniaudio.sound_get_loop_point @source, out loop_begin, out loop_end
    loop_begin.seconds..loop_end.seconds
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
