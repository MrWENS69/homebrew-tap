class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.2/sluaint_v0.4.2_macos-arm64.zip"
      sha256 "bc29cb038f72edebbff29ea5f0265e34a699228dc0318ea29887ff1a354406af"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.2/sluaint_v0.4.2_macos-x64.zip"
      sha256 "8a68ab9fb4ac5d6209e4f2c11cc5318a4e40f664d3d6e6af74ed04f0e0eb2f04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.2/sluaint_v0.4.2_linux-arm64.zip"
      sha256 "5603eb7ef304f69d87c7340bd06237eb254c6789cf6ade1b0870372120adf50a"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.2/sluaint_v0.4.2_linux64.zip"
      sha256 "124c3b1ab0a97d66b1ac0141cf684a442b15ec164a1d7d243ddfd0dc1573832b"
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
