class Workpot < Formula
  desc "Local service and CLI that keep track of your git repositories"
  homepage "https://github.com/rubenlr/workpot"
  # The macOS tarball is the default, so that the formula has a URL on every machine. Where
  # there is no binary, `depends_on arch:` below stops the installation with the reason.
  url "https://github.com/rubenlr/workpot/releases/download/v0.2.12/workpot-0.2.12-aarch64-apple-darwin.tar.gz"
  sha256 "377aae40c4cf2f97fdaf9028068bc97a0a07b872fc8a35ea8805c99e58db4d8e"
  license "Unlicense"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/rubenlr/workpot/releases/download/v0.2.12/workpot-0.2.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc39009a3abf48aa869bc43b5b108b34f6615b91a98e8a71fb90530582c02087"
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
