class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.4.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.4/sluaint_v0.4.4_macos-arm64.zip"
      sha256 "dd832096f609c4bd375af71fab19266d955d213ad930f9c4e44c18f70e8e75bc"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.4/sluaint_v0.4.4_macos-x64.zip"
      sha256 "d7e67362b9c9a59bd656ab735f0a91cd005c4ee0a18b5158b7105fa70f306870"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.4/sluaint_v0.4.4_linux-arm64.zip"
      sha256 "47dd2fbd0a80de72a27eac8c6ec0bb3fa02573d71d6fa05514904be5e6d74349"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.4.4/sluaint_v0.4.4_linux64.zip"
      sha256 "c275e7bd41c2c43f23d2dca16cfc87e6adaf22e188bd63f9b331d2dc07d881fc"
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
