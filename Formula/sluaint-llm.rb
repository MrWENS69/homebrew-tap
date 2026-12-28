class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.3/sluaint_v0.4.3_macos-arm64.zip"
      sha256 "2352489c6409cabd4c300a9dd52f65c742a70a37e473042b69b980df3f8909b8"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.3/sluaint_v0.4.3_macos-x64.zip"
      sha256 "8a3ddd7937ce29f7e40ca93d16262165743de380f1669620a7490a296a8fce08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.3/sluaint_v0.4.3_linux-arm64.zip"
      sha256 "36d6294e0428e06060145448e5d4aacf5455742ceee02734f16313fbd569714f"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.3/sluaint_v0.4.3_linux64.zip"
      sha256 "f3f448d8160c3af6e2f4686c611291fccf548309afe53ae773784a5c7096048f"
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
