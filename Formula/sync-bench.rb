class SyncBench < Formula
  desc "Catch iCloud sync mistakes before they ship"
  homepage "https://syncbench.dev"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.2/sync-bench-v0.1.2-macos-universal.tar.gz"
      sha256 "3a36b014fc502a30d6ddfdb023a1859d974f6a192720c3e10e5511b22cc85ea4"
    end
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.2/sync-bench-v0.1.2-macos-universal.tar.gz"
      sha256 "3a36b014fc502a30d6ddfdb023a1859d974f6a192720c3e10e5511b22cc85ea4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sync-bench/sync-bench/releases/download/v0.1.2/sync-bench-v0.1.2-linux-x86_64.tar.gz"
      sha256 "cb75927841e6bb342fc37672926e1bc3d3e6dad4544da7f656b7a211635e1375"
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
