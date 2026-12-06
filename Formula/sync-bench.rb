class SyncBench < Formula
  desc "Catch iCloud sync mistakes before they ship"
  homepage "https://syncbench.dev"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.4/sync-bench-v0.1.4-macos-universal.tar.gz"
      sha256 "3e93dfbdb33c68fb60e858c750f22b5e5d2031b1337be458f903ffc4f6abc748"
    end
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.4/sync-bench-v0.1.4-macos-universal.tar.gz"
      sha256 "3e93dfbdb33c68fb60e858c750f22b5e5d2031b1337be458f903ffc4f6abc748"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.4/sync-bench-v0.1.4-linux-arm64.tar.gz"
      sha256 "0fe1f7fb462d5aeddea556f453dcf545cb6619b0ddbd2850ec1791aa5b15be53"
    end
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.4/sync-bench-v0.1.4-linux-x86_64.tar.gz"
      sha256 "84e603de51feb85ae3a70ba7fcb76b1b3785ca7cb02dfeeb0e82dea196f41289"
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
