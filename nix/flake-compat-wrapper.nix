let
  TARBALL_URL = "https://git.lix.systems/lix-project/flake-compat/archive/main.tar.gz";

  inherit (builtins) fromJSON readFile;

  lock = fromJSON (readFile ../flake.lock);
  locked =
    lock.nodes.flake-compat.locked or {
      rev = null;
      url = null;
    };
  inherit (locked) rev url;

  flakeCompat =
    if (url != null) then
      fetchGit { inherit rev url; }
    else
      fetchTarball {
        url = TARBALL_URL;
      };
in
import flakeCompat { src = ../.; }
