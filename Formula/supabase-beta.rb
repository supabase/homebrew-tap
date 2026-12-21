class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.15/supabase_3.8.0-beta.15_darwin_arm64.tar.gz"
      sha256 "8ff435a54eea2ef381e81c00a85d4e1b0f02a6f70bda95717d63990748713955"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.15/supabase_3.8.0-beta.15_darwin_amd64.tar.gz"
      sha256 "35503c4b28339e7000ec17f47a9dfc683433020017312c35affbfcf69d1f3090"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.15/supabase_3.8.0-beta.15_linux_arm64.tar.gz"
      sha256 "e0bf564c4ecf7571db75e5014267a76866a0556f6ce309d370063fbddaa1857a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.15/supabase_3.8.0-beta.15_linux_amd64.tar.gz"
      sha256 "18678584beee3e7a8676ba549285df5e40970f399b4b84554f11fc77875244cc"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
