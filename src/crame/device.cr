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

  def master_volume : Float64
    LibMiniaudio.device_get_master_volume @device
  end

  def master_volume=(volume : Float64)
    LibMiniaudio.device_set_master_volume @device, volume
  end
end
