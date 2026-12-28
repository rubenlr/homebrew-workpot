class Workpot < Formula
  desc "Local service and CLI that keep track of your git repositories"
  homepage "https://github.com/rubenlr/workpot"
  # The macOS tarball is the default, so that the formula has a URL on every machine. Where
  # there is no binary, `depends_on arch:` below stops the installation with the reason.
  url "https://github.com/rubenlr/workpot/releases/download/v0.2.10/workpot-0.2.10-aarch64-apple-darwin.tar.gz"
  sha256 "1caeb4e66d04e28f3dee987103b9ec7692e77402523b51b5e5cf06636628e93c"
  license "Unlicense"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/rubenlr/workpot/releases/download/v0.2.10/workpot-0.2.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08e9c6b0b0699e82486beb1a2d14eb1d12cbc79ed979e73a3e68adf871347841"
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
