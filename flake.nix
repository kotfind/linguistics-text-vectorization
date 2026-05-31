{
  inputs = {
    nixpkgs.url = "nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {inherit system;};

      inherit (pkgs) mkShell;

      python = pkgs.python3.withPackages (pypkgs:
        with pypkgs; [
          ipykernel
          jupyterlab
          jupyterlab-lsp
          python-lsp-server

          numpy
          pandas
          matplotlib
          scikit-learn
        ]);

      shell = mkShell {
        name = "linguistics-text-vectorization-shell";
        buildInputs = [python];
      };
    in {
      devShells.default = shell;
    });
}
