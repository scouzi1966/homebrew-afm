class Afm < Formula
  desc "Apple Foundation Models + MLX local models — OpenAI-compatible API, WebUI, all Swift"
  homepage "https://github.com/scouzi1966/maclocal-api"
  url "https://github.com/scouzi1966/maclocal-api/releases/download/v0.9.23/afm-v0.9.23-arm64.tar.gz"
  version "0.9.23"
  sha256 "489202715a3ac493208c8d4ad232214266dcde055bd390ccff0c5f19728c35eb"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  conflicts_with "afm-next", "afm-staging", because: "all install an `afm` executable"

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
      AFM requires an Apple Silicon Mac running macOS 26 or later.

      For Apple Foundation Models, enable Apple Intelligence in System Settings → Apple Intelligence & Siri.

      Start AFM
        afm -w                                  # WebUI with Apple Foundation Model
        afm -w -g                               # WebUI + API gateway (discovers Ollama, LM Studio, etc.)
        afm -s "Hello, AI!"                     # Single prompt mode

      Run local models with MLX, the default for afm mlx
        afm mlx -m mlx-community/Qwen2.5-0.5B-Instruct-4bit -s "Hello"
        afm mlx -m mlx-community/gemma-3-4b-it-8bit -w
        afm mlx -w                              # Interactive model picker

      Inspect MLX inference profiles
        afm mlx --profile-list

      Get help
        afm --help                              # Full options
        afm mlx --help                          # MLX options
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/afm --version").strip
    assert_match "mlx", shell_output("#{bin}/afm --help")
    assert_match "balanced", shell_output("#{bin}/afm mlx --profile-list").downcase
    assert_match "comprehensive", shell_output("#{bin}/afm mlx --eval-list")
    assert_path_exists share/"afm/webui/index.html"
  end
end
