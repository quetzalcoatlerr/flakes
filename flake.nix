{
  outputs = {}: {
    templates = {
      c = {
        path = ./cT;
        description = "C project template with a basic devShell flake + editorconfig and some other stuff";
      };

      hs = {
        path = ./hsT;
        description = "Haskell project template";
      };

      clj = {
        path = ./cljT;
        description = "Clojure project template";
      };
    };
  };
}
