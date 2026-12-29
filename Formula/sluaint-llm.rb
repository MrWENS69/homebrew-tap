class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.4.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.5/sluaint_v0.4.5_macos-arm64.zip"
      sha256 "1ea963edff9070384fa1d40b2d3a52b28d04812e0a664f944c231fadd4af121c"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.5/sluaint_v0.4.5_macos-x64.zip"
      sha256 "2fef6384509bbf830cd5c3424d615888b2849f544e8614e1b74f487c06c41b4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.5/sluaint_v0.4.5_linux-arm64.zip"
      sha256 "dba3801f3beb8fa9d9828452d2648c6353509550fa0978e814a9bb150098699e"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.5/sluaint_v0.4.5_linux64.zip"
      sha256 "c1b261de68e6bb125f752ba64a969379ef5ff56be3a62e950ab5f11c8b46df5c"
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
