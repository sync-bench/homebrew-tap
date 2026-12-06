class SyncBench < Formula
  desc "Catch iCloud sync mistakes before they ship"
  homepage "https://syncbench.dev"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.1/sync-bench-v0.1.1-macos-universal.tar.gz"
      sha256 "d792947179b534ef9ce4649d4cf2aa97b250936f7c7f45c6a7195ab3a6116998"
    end
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.1/sync-bench-v0.1.1-macos-universal.tar.gz"
      sha256 "d792947179b534ef9ce4649d4cf2aa97b250936f7c7f45c6a7195ab3a6116998"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.1/sync-bench-v0.1.1-linux-x86_64.tar.gz"
      sha256 "cbe7f6e4aa0e520af2b11d2f646a83862cefe64c490c27f8e155aa78bd2854b3"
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
