require "opengl"

# `Shader` is a class used to apply shader effects onto drawable elements on the window.
# It uses GLSL language, and currently only passing the shader file paths is supported.
@[Experimental("OpenGL 2.1 only is supported for now, with plans to update to OpenGL 3.3 or 4.5 later on. Expect breaking changes in the future")]
class Crame::Shader
  # Creates a new shader given its vertex and fragment shaders path.
  def initialize(vertex : String | Path, fragment : String | Path)
    @vertex = 0u32
    @fragment = 0u32
    case vertex
    when String
      @vertex = !vertex.empty? ? load_shader_file vertex, LibGL::ShaderType::VertexShader : 0u32
    when Path
      @vertex = !File.empty?(vertex) ? load_shader_file vertex, LibGL::ShaderType::VertexShader : 0u32
    end

    case fragment
    when String
      @fragment = !fragment.empty? ? load_shader_file fragment, LibGL::ShaderType::FragmentShader : 0u32
    when Path
      @fragment = !File.empty?(fragment) ? load_shader_file fragment, LibGL::ShaderType::FragmentShader : 0u32
    end

    @program = LibGL.create_program
    LibGL.attach_shader @program, @vertex
    LibGL.attach_shader @program, @fragment
    LibGL.link_program @program
  end

  def finalize
    LibGL.detach_shader @program, @vertex
    LibGL.detach_shader @program, @fragment
    LibGL.delete_shader @vertex
    LibGL.delete_shader @fragment
    LibGL.delete_program @program
  end

  # Specifies a value for the given uniform variable.
  def uniform(uniform : String, value)
    location = LibGL.get_uniform_location @program, uniform
    case value
    when Int32
      LibGL.uniform_1i location, value
    when Float64
      LibGL.uniform_1f location, value
    when Vector2
      LibGL.uniform_2f location, value.x, value.y
    when Color
      LibGL.uniform_4f location, value.r, value.g, value.b, value.a
    else
      raise ArgumentError.new "Invalid value type"
    end
  end

  # Applies the shader to the given block of draw calls.
  def apply(&block)
    LibGL.use_program @program
    block.call
    LibGL.use_program 0
  end

  private def load_shader_content(content : String, type : LibGL::ShaderType)
    shader = LibGL.create_shader type
    unsafe_type = content.to_unsafe
    LibGL.shader_source shader, 1, pointerof(unsafe_type), nil
    LibGL.compile_shader shader
    shader
  end

  private def load_shader_file(path : String | Path, type : LibGL::ShaderType)
    source = File.read path
    shader = LibGL.create_shader type
    unsafe_type = source.to_unsafe
    LibGL.shader_source shader, 1, pointerof(unsafe_type), nil
    LibGL.compile_shader shader
    shader
  end
end
