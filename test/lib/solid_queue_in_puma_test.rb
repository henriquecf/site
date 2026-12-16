require "test_helper"
require "puma"
require "puma/configuration"

# Production runs Solid Queue inside Puma (SOLID_QUEUE_IN_PUMA) on a 2.4 GB
# server. Async mode runs the supervisor, dispatcher, worker and scheduler as
# threads in the Puma process instead of four forked processes, which saves
# roughly 300 MB there.
class SolidQueueInPumaTest < ActiveSupport::TestCase
  test "runs Solid Queue as threads when SOLID_QUEUE_IN_PUMA is set" do
    options = puma_options("SOLID_QUEUE_IN_PUMA" => "true")

    assert_equal :async, options[:solid_queue_mode]
  end

  test "leaves Solid Queue out of Puma when SOLID_QUEUE_IN_PUMA is unset" do
    options = puma_options("SOLID_QUEUE_IN_PUMA" => nil)

    assert_nil options[:solid_queue_mode]
  end

  test "gives every production database room for Puma and job threads in one process" do
    configs = ActiveRecord::DatabaseConfigurations.new(
      YAML.safe_load(ERB.new(Rails.root.join("config/database.yml").read).result, aliases: true)
    ).configs_for(env_name: "production")

    # Web threads and job threads now share each pool; the queue database also
    # serves the pollers, dispatcher, scheduler and heartbeats.
    configs.each do |config|
      assert_operator config.configuration_hash[:max_connections].to_i, :>=, 10, config.name
    end
  end

  private
    def puma_options(env)
      saved = env.keys.to_h { |key| [ key, ENV[key] ] }
      env.each { |key, value| ENV[key] = value }

      config = Puma::Configuration.new({}, { config_files: [ Rails.root.join("config/puma.rb").to_s ] })
      config.load
      config.clamp
      config.options
    ensure
      saved.each { |key, value| ENV[key] = value }
    end
end
