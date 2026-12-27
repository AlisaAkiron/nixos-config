{ ... }:

{
  nixpkgs.overlays = [
    # kubernetes-helm 4.2.0 fails to build on Darwin: the Darwin-only preCheck
    # still patches test files under cmd/helm/, but Helm 4 moved them to pkg/cmd/.
    # Mirror the upstream fix by rewriting the paths in preCheck.
    # Remove once https://github.com/NixOS/nixpkgs/issues/532255 is fixed upstream.
    (final: prev: {
      kubernetes-helm = prev.kubernetes-helm.overrideAttrs (old: {
        preCheck =
          builtins.replaceStrings
            [
              "cmd/helm/dependency_build_test.go"
              "cmd/helm/dependency_update_test.go"
              "cmd/helm/install_test.go"
              "cmd/helm/pull_test.go"
            ]
            [
              "pkg/cmd/dependency_build_test.go"
              "pkg/cmd/dependency_update_test.go"
              "pkg/cmd/install_test.go"
              "pkg/cmd/pull_test.go"
            ]
            old.preCheck;
      });
    })

    # platformio-core 6.2.0 pins marshmallow to 3.26.1, whose pyproject.toml
    # requires flit_core<4, failing against nixpkgs's flit-core 4.2.0.
    # Relax the build-system constraint on platformio-core's private marshmallow.
    # Remove once https://github.com/NixOS/nixpkgs/issues/607150 is fixed upstream.
    (final: prev: {
      platformio-core = prev.platformio-core.override {
        python3 = prev.python3 // {
          override =
            args:
            prev.python3.override (
              args
              // {
                packageOverrides = final.lib.composeExtensions (args.packageOverrides or (_: _: { })) (
                  _pyFinal: pyPrev: {
                    marshmallow = pyPrev.marshmallow.overridePythonAttrs (old: {
                      postPatch = (old.postPatch or "") + ''
                        substituteInPlace pyproject.toml \
                          --replace-fail 'flit_core<4' 'flit_core'
                      '';
                    });
                  }
                );
              }
            );
        };
      };
    })
  ];
}
