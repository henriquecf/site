# The ruby_llm_models table is RubyLLM's model registry in this app. It was
# filled from the list RubyLLM shipped at the time, so models released since
# (Claude Haiku 5.5, which the chat now runs on) are missing. Reload it from
# the list bundled with the installed gem. Models no longer listed are deleted,
# except those a chat still uses, which are kept and marked unlisted.
class ReloadRubyLlmModelRegistry < ActiveRecord::Migration[8.1]
  def up
    RubyLLM.models.load_from_json(RubyLLM::Models.bundled_registry_file)
    RubyLLM::ActiveRecord::Model.save_to_database
  end

  def down
    # Nothing to undo: the previous registry is a subset of this one.
  end
end
