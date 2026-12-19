{
  stdenv,
  lib,
  rustPlatform,
  sqlite,
  ffmpeg,
  deno,
}:

rustPlatform.buildRustPackage {
  pname = "mytube";
  version = "v0.8.1";
  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.difference ./. ./result;
  };
  propagatedBuildInputs = [
		sqlite
    ffmpeg
    deno
	];
  cargoHash = "sha256-ccTdpeMMfuZ7SQADk36SAmeKM9CmkGHgWiHhe5JWA+E=";
	cargoLock.lockFile = ./Cargo.lock;
}
