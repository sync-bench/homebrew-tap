class SyncBench < Formula
  desc "Catch iCloud sync mistakes before they ship"
  homepage "https://syncbench.dev"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.0/sync-bench-v0.1.0-macos-universal.tar.gz"
      sha256 "dbcd770c0b0afb7e1ea3b17b3d8f59559d56f6b65aabd302e13ef0d3811ef4d5"
    end
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.0/sync-bench-v0.1.0-macos-universal.tar.gz"
      sha256 "dbcd770c0b0afb7e1ea3b17b3d8f59559d56f6b65aabd302e13ef0d3811ef4d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.0/sync-bench-v0.1.0-linux-x86_64.tar.gz"
      sha256 "852e1ba3e24cfb9a2e84489db9095ec27d4895683ed5ea2d6c6c0d687cf5f159"
    end
  end

  def install
    bin.install "sync-bench"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/sync-bench.bash" => "sync-bench"
    zsh_completion.install "completions/_sync-bench"
    fish_completion.install "completions/sync-bench.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sync-bench --version")
  end
end
