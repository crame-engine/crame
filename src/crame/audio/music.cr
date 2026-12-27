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
  def loop_point=(loop_point : Range(Time::Span?, Time::Span?))
    raise ArgumentError.new("loop_point can't be exclusive") if loop_point.exclusive? && !loop_point.end.nil?

    set_loop_point loop_point.begin, loop_point.end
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

  private def set_loop_point(begin_point : Time::Span?, end_point : Time::Span?)
    if begin_point.nil?
      begin_point = 0.seconds
    end
    if end_point.nil?
      end_point = duration + 1.milliseconds
    end

    LibMiniaudio.sound_set_loop_point @source, begin_point.total_seconds, end_point.total_seconds
  end
end
