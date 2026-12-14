{
  config,
  flakeRoot,
  ...
}: {
  xdg.configFile."omniwm".source =
    config.lib.file.mkOutOfStoreSymlink
    "${flakeRoot}/home/programs/desktop/omniwm/config";
}
