# Homebrew formula template — values are substituted from a GitHub release
# by scripts/update-homebrew.sh. Drop the rendered file into a tap repo
# (e.g. alldoq/homebrew-tap) as Formula/logq.rb.
class Logq < Formula
  desc "Local-first JSONL log explorer powered by DuckDB"
  homepage "https://alldoq.github.io/logq/"
  version "0.1.2"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/alldoq/logq/releases/download/v0.1.2/logq-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "9f14f574b0d07f4d666b675e2be537d27945afb6c0b429e76cefcda5bcecdcfc"
    end
    on_intel do
      url "https://github.com/alldoq/logq/releases/download/v0.1.2/logq-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "3f0b605549e70f8b467a2fdbf921bf27f9b093d042f05344d8016b23c066c8b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alldoq/logq/releases/download/v0.1.2/logq-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cc52f7c47d7e4ccf2661968603b2b4a1cbcb6477788746a7ce027b4af28e315"
    end
    on_intel do
      url "https://github.com/alldoq/logq/releases/download/v0.1.2/logq-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f93df8db7be2840af96de478ebd5df2d6e5d9518245b77ea103bc149874b6ffa"
    end
  end

  def install
    bin.install "logq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/logq --version")
  end
end
