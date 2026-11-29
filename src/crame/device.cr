require "miniaudio"

# :nodoc:
class Crame::Device
  @@device : Device = new

  protected getter device : LibMiniaudio::AudioDevice

  private def initialize
    config = Miniaudio.device_config_init
    LibMiniaudio.device_create pointerof(config), out @device
    at_exit { LibMiniaudio.device_destroy @device }
  end

  def self.instance
    @@device
  end
end
