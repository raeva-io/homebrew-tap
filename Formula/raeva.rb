class Raeva < Formula
  desc "Raeva CLI - lockfile companion for Maven projects"
  homepage "https://raeva.io"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raeva-io/raeva/releases/download/v0.6.1/raeva-aarch64-apple-darwin.tar.gz"
      sha256 "fd002095a570df217f665b2cedbcdf98a764d75a6d3276dc0a292302b65cebe9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raeva-io/raeva/releases/download/v0.6.1/raeva-x86_64-apple-darwin.tar.gz"
      sha256 "ca6567d0330119184373d558371d365e3a4e5ef004969d882ac85c9195037ade"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raeva-io/raeva/releases/download/v0.6.1/raeva-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79b9a6332beffd3f83b506f6069ff34a34ed4016e1f9c5c3a46f42d30cebe3b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raeva-io/raeva/releases/download/v0.6.1/raeva-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "baff0732b68670f021e1a41129d9546d06f4ce9cbea3f09d88d7cde920390431"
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
