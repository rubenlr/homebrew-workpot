class Workpot < Formula
  desc "Local service and CLI that keep track of your git repositories"
  homepage "https://github.com/rubenlr/workpot"
  # The macOS tarball is the default, so that the formula has a URL on every machine. Where
  # there is no binary, `depends_on arch:` below stops the installation with the reason.
  url "https://github.com/rubenlr/workpot/releases/download/v0.2.2/workpot-0.2.2-aarch64-apple-darwin.tar.gz"
  sha256 "97f87d4d297a46fa02073912a4efaee4a70cd8a402b703e59c9c1deb6b164e2c"
  license "Unlicense"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/rubenlr/workpot/releases/download/v0.2.2/workpot-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9345d478a9337d9dbb4f4e28e333bb43feceafd22eddb6dc6b3cedb90635f812"
    end
  end

  def install
    bin.install "workpot"
  end

  service do
    run [opt_bin/"workpot", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/workpot.log"
    error_log_path var/"log/workpot.log"
  end

  test do
    assert_equal "workpot #{version}", shell_output("#{bin}/workpot --version").strip
  end
end
