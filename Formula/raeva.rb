class Raeva < Formula
  desc "Raeva CLI - lockfile companion for Maven projects"
  homepage "https://raeva.io"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raeva-io/raeva/releases/download/v0.8.1/raeva-aarch64-apple-darwin.tar.gz"
      sha256 "c59a85b2207dc438858f6f3323910c7790a7573d42939600c5d2cc9958ed9168"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raeva-io/raeva/releases/download/v0.8.1/raeva-x86_64-apple-darwin.tar.gz"
      sha256 "6da9563a88cbe2659669a8f5986c34ed5516366439f7de44a27b21866b2cec45"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raeva-io/raeva/releases/download/v0.8.1/raeva-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eff595e82e3f92bb53ad9708808235fb18d9494d526abec53b59fd0a4c9464ac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raeva-io/raeva/releases/download/v0.8.1/raeva-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12b841f2fe38ca9e986a0f3b605eccbbcfbf8ed8c2f4df2966bcbb2290d5298f"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "raeva"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "raeva"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "raeva"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "raeva"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
