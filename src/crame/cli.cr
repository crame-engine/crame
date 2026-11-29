require "file_utils"
require "ecr"
require "option_parser"
require "./version"

# :nodoc:
module Crame::CLI
  class_property title : String = "Crame"
  class_property width : Int32 = 800
  class_property height : Int32 = 600

  def self.run(args : Array(String) = ARGV)
    parse args
  end

  private def self.parse(args : Array(String))
    parser = OptionParser.new do |parse|
      parse.banner = "Usage: crame [command]"
      parse.on "new", "Create a new project" do
        parse.banner = "Usage: crame new <game>"
        parse.on "-t NAME", "--title=NAME", "Define a default window title for the game" do |title|
          @@title = title
        end
        parse.on "-x NUMBER", "--width=NUMBER", "Define the default width for the game" do |width|
          @@width = width.to_i
        end
        parse.on "-y NUMBER", "--height=NUMBER", "Define the default height for the game" do |height|
          @@height = height.to_i
        end
        parse.unknown_args do |arg, _|
          raise Exception.new "Argument <game> is missing" if arg.empty?

          generate_project arg[0]
          install_crame arg[0]
        end
      end
      parse.on "version", "Show crame version" do
        puts "Crame v#{Crame::VERSION}"
        puts "Made using Crystal v#{Crystal::VERSION}"
        exit
      end
      parse.on "-h", "--help", "Show this help" do
        puts parse
        exit
      end
    end

    parser.parse args
  end

  def self.generate_project(name : String)
    target_dir = Path.new "."
    project_path = target_dir / name
    if Dir.exists? project_path
      STDERR.puts "Directory #{name} already exists."
      exit 1
    end

    FileUtils.mkdir_p project_path / "src"
    render_template ["templates/shard.yml.ecr"], project_path
    render_template ["templates/main.cr.ecr"], project_path / "src"
  end

  def self.install_crame(name : String)
    target_dir = Path.new "."
    project_path = target_dir / name
    status = Process.run(
      "shards",
      args: ["install"],
      chdir: project_path,
      output: Process::Redirect::Inherit,
      error: Process::Redirect::Inherit
    )
    unless status.success?
      raise "Error while trying to install the crame shard."
    end
  end

  macro render_template(files, out_dir)
    {% for path in files %}
      Dir.mkdir_p {{ out_dir }}
      File.write File.join({{ out_dir }}, File.basename({{ path }}).gsub /\.ecr$/, ""), ECR.render {{ path }}
    {% end %}
  end
end

Crame::CLI.run
