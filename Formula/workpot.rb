class Workpot < Formula
  desc "Local service and CLI that keep track of your git repositories"
  homepage "https://github.com/rubenlr/workpot"
  # The macOS tarball is the default, so that the formula has a URL on every machine. Where
  # there is no binary, `depends_on arch:` below stops the installation with the reason.
  url "https://github.com/rubenlr/workpot/releases/download/v0.2.4/workpot-0.2.4-aarch64-apple-darwin.tar.gz"
  sha256 "c9361464b70f2ee82e4091cb8bbd2a3a0a7b0a186eb432673c7fe578c6c6ef36"
  license "Unlicense"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/rubenlr/workpot/releases/download/v0.2.4/workpot-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2ebd83111d6591464af8aea73737ad4d21eaf2de75443a572ff08bac7bd1b36"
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
