class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.4.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.7/sluaint_v0.4.7_macos-arm64.zip"
      sha256 "9440d52e82c04261078034cb1ff1842dc75e4fe8471705fee8798467ff7bc7ff"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.7/sluaint_v0.4.7_macos-x64.zip"
      sha256 "1bfa2859f12d2e8f8aae5f14bdcb1912c33071cb097fb8fb3b1f07d69d561d62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.7/sluaint_v0.4.7_linux-arm64.zip"
      sha256 "74f20194084b254a880233fd13a57ce104b3f926b20fe771962790d809177238"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.7/sluaint_v0.4.7_linux64.zip"
      sha256 "a32635c3fab7626bd8b6104bd51d0da47bdab23df60026773418f4585ff2aad8"
    end
  end

  def install
    bin.install "sluaint"
    doc.install "NOTICE.md", "LICENSE"
  end

  test do
    (testpath/"hello.luau").write <<~SLUA
      ll.Say(PUBLIC_CHANNEL, "Hello")
    SLUA
    system bin/"sluaint", "--strict", testpath/"hello.luau"
  end
end
