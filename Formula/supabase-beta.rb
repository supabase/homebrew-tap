class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.11/supabase_3.8.0-beta.11_darwin_arm64.tar.gz"
      sha256 "228dd7e153918900e7d3e2e927af0e59ecb61f0592021640709e5215a813fb34"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.11/supabase_3.8.0-beta.11_darwin_amd64.tar.gz"
      sha256 "226aef02df4965d3cb8e4f74c2de787624d3e5cb20fb23e372efff8431d23937"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.11/supabase_3.8.0-beta.11_linux_arm64.tar.gz"
      sha256 "592a44bc5cc9da0fd7f7dea98dd2f5d32d72a44114fce4604015793ebf1e175b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.11/supabase_3.8.0-beta.11_linux_amd64.tar.gz"
      sha256 "db319d00481c45d2d67b2dc14f4d3c2423367a3dcf867d9fb0967ae98176a41b"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
