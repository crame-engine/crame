require "opengl"

class Crame::Shader
  @vertex : UInt32
  @fragment : UInt32

  def initialize(vertex : String | Path, fragment : String | Path)
    @vertex = load_shader_file vertex, LibGL::ShaderType::VertexShader
    @fragment = load_shader_file fragment, LibGL::ShaderType::FragmentShader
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
