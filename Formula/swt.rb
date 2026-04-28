class Swt < Formula
  desc "Browse, search, resume and delete AI coding sessions"
  homepage "https://github.com/yudu-steven/swt"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/yudu-steven/swt/releases/download/v#{version}/swt-macos-intel"
    elsif Hardware::CPU.arm?
      url "https://github.com/yudu-steven/swt/releases/download/v#{version}/swt-macos-apple-silicon"
    end
  end

  on_linux do
    url "https://github.com/yudu-steven/swt/releases/download/v#{version}/swt-linux-x64"
  end

  def install
    bin.install Dir["swt-*"].first => "swt"
  end

  test do
    system "#{bin}/swt", "--version"
  end
end
