# Workaround: update dae temporarily

final: prev:

{

  dae = prev.dae.overrideAttrs (old: {

    version = "2.1.3";

    src = old.src.overrideAttrs {
      hash = "sha256-SAPTkZUqOKMmOAYvc0pTfXPmefRNJiPi0KVkzomBGmQ=";
    };

  });

}
