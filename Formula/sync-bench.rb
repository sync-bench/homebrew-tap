class SyncBench < Formula
  desc "Catch iCloud sync mistakes before they ship"
  homepage "https://syncbench.dev"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.3/sync-bench-v0.1.3-macos-universal.tar.gz"
      sha256 "1f9e9b3c53932ee9ec7f11f0e5bf9d689d952c0fcc174ddb923a1a634acfd00c"
    end
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.3/sync-bench-v0.1.3-macos-universal.tar.gz"
      sha256 "1f9e9b3c53932ee9ec7f11f0e5bf9d689d952c0fcc174ddb923a1a634acfd00c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.3/sync-bench-v0.1.3-linux-x86_64.tar.gz"
      sha256 "8b324aa06ace9116026dc7e0eeba2c41760a022a49795bcffc3d9b5f56c5af5b"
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
