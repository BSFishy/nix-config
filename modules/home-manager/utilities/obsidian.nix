_:

{
  programs.obsidian = {
    enable = true;

    vaults.notebook = {
      enable = true;
      target = "notebook";

      settings.corePlugins = [
        "file-explorer"
        "global-search"
        "switcher"
        "graph"
        "backlink"
        "canvas"
        "outgoing-link"
        "tag-pane"
        "properties"
        "page-preview"
        {
          name = "daily-notes";
          settings = {
            folder = "daily";
          };
        }
        "templates"
        "note-composer"
        "command-palette"
        "editor-status"
        "bookmarks"
        "outline"
        "word-count"
        "file-recovery"
        "bases"
        "slash-command"
      ];
    };
  };
}
