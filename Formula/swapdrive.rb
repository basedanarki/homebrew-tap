class Swapdrive < Formula
  desc "Fast native Rust hot/cold object storage, folder mirror backup, and agent-first swap CLI"
  homepage "https://github.com/basedanarki/swapdrive"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/basedanarki/swapdrive/releases/download/v0.3.0/swapdrive-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2d092a3c51907b0fd6b0dbbc53d048ac5df32c448dacea3c2c9d08c09673039f"
    else
      url "https://github.com/basedanarki/swapdrive/releases/download/v0.3.0/swapdrive-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "5c5bf3333d0e5c467503c351e587f0e019564aca6356862da6c0e3c87df71e2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/basedanarki/swapdrive/releases/download/v0.3.0/swapdrive-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd550be30ccd2ec5a6718788a1fabd5b0000c07047c00a6b93af588d721f32fb"
    else
      url "https://github.com/basedanarki/swapdrive/releases/download/v0.3.0/swapdrive-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "670aae4d5a7c9df3d30710755309ec2e64bc447c696b64d0cd84948533cbf506"
    end
  end

  def install
    bin.install "swapdrive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swapdrive --version")
  end
end
