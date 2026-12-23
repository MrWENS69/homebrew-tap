class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.3.0/sluaint_v0.3.0_macos-arm64.zip"
      sha256 "727a6f6287ced2d29d296cac16f65a2a2b8e53f8dba1ac7c25db2a652fdd03d1"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.3.0/sluaint_v0.3.0_macos-x64.zip"
      sha256 "e48a3eee7d3c33ddd0b47bb92f3c2f746741c15841a77a99fc0e846e75f5209a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.3.0/sluaint_v0.3.0_linux-arm64.zip"
      sha256 "3baa75d7a06f61ee4ef39adccddb8708226a7c0b4d73c0d52f44d266c2229b81"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.3.0/sluaint_v0.3.0_linux64.zip"
      sha256 "010fa5a8b9281745f440780ca9352b2258312f2986076be9851a8b2b9a409844"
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
