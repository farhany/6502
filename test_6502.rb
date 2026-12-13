require "minitest/autorun"
require "open3"
require "tempfile"
require "rbconfig"
require_relative "6502"

class CPU6502Test < Minitest::Test
  def test_zero_flag_tracks_result
    cpu = CPU6502.new

    cpu.set_zero(0)
    assert_equal 1, cpu.instance_variable_get(:@flag)[:Z]

    cpu.set_zero(1)
    assert_equal 0, cpu.instance_variable_get(:@flag)[:Z]
  end

  def test_compare_sets_zero_when_register_matches
    cpu = CPU6502.new
    cpu.instance_variable_get(:@register)[:X] = 3

    cpu.cpx_immediate(3)
    assert_equal 1, cpu.instance_variable_get(:@flag)[:Z]

    cpu.cpx_immediate(2)
    assert_equal 0, cpu.instance_variable_get(:@flag)[:Z]
  end

  def test_command_uses_image_path_argument
    script = File.expand_path("6502.rb", __dir__)
    Tempfile.create("6502-empty-image") do |image|
      output, status = Open3.capture2e(RbConfig.ruby, script, image.path)

      assert status.success?, output
      assert_includes output, "File size: 0"
    end
  end
end
