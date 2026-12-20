class AfmAT0920 < Formula
  desc "Apple Foundation Models + MLX local models — OpenAI-compatible API, WebUI, all Swift"
  homepage "https://github.com/scouzi1966/maclocal-api"
  url "https://github.com/scouzi1966/maclocal-api/releases/download/v0.9.20/afm-v0.9.20-arm64.tar.gz"
  version "0.9.20"
  sha256 "24b1ee0c4e9ab407f9fb2c5628255c934dcd2fcd2f416c5a536fe01eb506a808"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  keg_only :versioned_formula

  def install
    libexec.install "afm"
    libexec.install "MacLocalAPI_AFMEvaluationHost.bundle"
    libexec.install "AFMKit_AFMKitMLX.bundle"
    libexec.install "AFMKit_AFMKitDwarfStar.bundle"
    (bin/"afm").write_env_script libexec/"afm", AFM_BUILD_VERSION: "v#{version}"

    if File.exist?("Resources/webui/index.html")
      (share/"afm/webui").install Dir["Resources/webui/*"]
    end
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      This version is keg-only. Your current afm command stays unchanged.
      Run this version directly with its full path.

        "#{opt_bin}/afm" --version
        "#{opt_bin}/afm" --help
        "#{opt_bin}/afm" mlx --help

      Enable Apple Intelligence to use Apple Foundation Models.
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/afm --version").strip
    assert_match "mlx", shell_output("#{bin}/afm --help")
    assert_match "comprehensive", shell_output("#{bin}/afm mlx --eval-list")
    assert_path_exists share/"afm/webui/index.html"
  end
end
