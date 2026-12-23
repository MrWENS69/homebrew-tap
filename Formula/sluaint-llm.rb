class SluaintLlm < Formula
  desc "Linter for Second Life SLua scripts, built on Linden Lab's SLua front end"
  homepage "https://github.com/MrWENS69/DARK_SLUA_AI_LLM"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.1.1/sluaint_v0.1.1_macos-arm64.zip"
      sha256 "c138a62198b82ffa2b9b938d97f389aa7152eb473d3cb0ddee8c55149a88f57b"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.1.1/sluaint_v0.1.1_macos-x64.zip"
      sha256 "177a6a3611daddf5d7f4bba61db2ee270c73719348df68cd5befc022b13e052e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.1.1/sluaint_v0.1.1_linux-arm64.zip"
      sha256 "a64682475aef1ece26c8fa9c632487df3c5a38e3317aca3dd26c9fd54c7e1a91"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_SLUA_AI_LLM/releases/download/v0.1.1/sluaint_v0.1.1_linux64.zip"
      sha256 "ed887cfef4b1d7938ab5abf4628a8232b0b643335052017b6e7d62f52210bf6c"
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
