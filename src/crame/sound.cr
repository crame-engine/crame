require "./source"
require "./device"
require "miniaudio"

# A `Sound` is an audio `Source` that is loaded into the RAM.
#
# Useful and suitable for short audio files.
class Crame::Sound < Crame::Source
  # Creates a new `Sound` given its `path`.
  def initialize(path : String | Path)
    result = LibMiniaudio.sound_create Device.instance.device, "#{path}", LibMiniaudio::SoundFlags::None, out @source
    raise File::NotFoundError.new("Sound not found", file: path) if result != LibMiniaudio::Result::Success
  end
end
