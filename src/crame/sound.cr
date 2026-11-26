require "./source"
require "miniaudio"

class Crame::Sound < Crame::Source
  def initialize(path : String | Path)
    config = Miniaudio.device_config_init
    LibMiniaudio.device_create pointerof(config), out @device
    result = LibMiniaudio.sound_create @device, "#{path}", LibMiniaudio::SoundFlags::None, out @source
    raise File::NotFoundError.new("Music not found", file: path) if result != LibMiniaudio::Result::Success
  end
end
