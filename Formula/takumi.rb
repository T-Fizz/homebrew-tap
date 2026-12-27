# Keep the existing stable alias until the next release.
class Takumi < Formula
  desc "Build and test packages across repositories"
  homepage "https://github.com/T-Fizz/takumi"
  version "1.0.3"
  license "AGPL-3.0-only"

  head do
    url "https://github.com/T-Fizz/takumi.git", branch: "dev"
    depends_on "go" => :build
  end

  on_macos do
    on_intel do
      url "https://github.com/T-Fizz/takumi/releases/download/v1.0.3/takumi_1.0.3_darwin_amd64.tar.gz"
      sha256 "f39bef89cc54f8fa7d0f05ecb295712894a6d7673754a2049743848d4194161c"
    end
    on_arm do
      url "https://github.com/T-Fizz/takumi/releases/download/v1.0.3/takumi_1.0.3_darwin_arm64.tar.gz"
      sha256 "2ccfb0881c37e14704a3678f0ce8e542cf670b2b8dc8fbba2087a6fd604470c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/T-Fizz/takumi/releases/download/v1.0.3/takumi_1.0.3_linux_amd64.tar.gz"
      sha256 "ae3a5bd8ff7db1de5f3f612bbc27c15e04fbafd610d8982567a93664d5122364"
    end
    on_arm do
      url "https://github.com/T-Fizz/takumi/releases/download/v1.0.3/takumi_1.0.3_linux_arm64.tar.gz"
      sha256 "35b9aa2b04aec9bc1c34307850863bba751403bab9420779b451dd0c6de5b931"
    end
  end

  def install
    if head?
      ENV["CGO_ENABLED"] = "0"
      ldflags = "-X github.com/tfitz/takumi/src/cli.version=#{version}"
      system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/takumi"
    else
      bin.install "takumi"
      bin.install_symlink bin/"takumi" => "t"
    end
  end

  test do
    refute (bin/"t").exist? if head?
    assert_equal "takumi version #{version}", shell_output("#{bin}/takumi --version").strip
  end
end
