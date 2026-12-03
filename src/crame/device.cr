require "miniaudio"

# `Device` is a singleton class used to control the main audio device.
class Crame::Device
  @@device : Device = new

  protected getter device : LibMiniaudio::AudioDevice

  private def initialize
    config = Miniaudio.device_config_init
    LibMiniaudio.device_create pointerof(config), out @device
    at_exit { LibMiniaudio.device_destroy @device }
  end

  # Returns an instance of `self` so their methods are available to use.
  def self.instance
    @@device
  end

  # Returns the volume of the main device.
  def master_volume : Float64
    LibMiniaudio.device_get_master_volume @device
  end

  # Sets the volume of the main device to a new `volume`.
  def master_volume=(volume : Float64)
    LibMiniaudio.device_set_master_volume @device, volume
  end
end
