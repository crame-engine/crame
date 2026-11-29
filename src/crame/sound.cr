require "./source"
require "miniaudio"

# A `Sound` is an audio `Source` that is loaded into the RAM.
#
# Useful and suitable for short audio files.
class Crame::Sound < Crame::Source
  # Creates a new `Sound` given its `path`.
  def initialize(path : String | Path)
    config = Miniaudio.device_config_init
    LibMiniaudio.device_create pointerof(config), out @device
    result = LibMiniaudio.sound_create @device, "#{path}", LibMiniaudio::SoundFlags::None, out @source
    raise File::NotFoundError.new("Music not found", file: path) if result != LibMiniaudio::Result::Success
  end
end
