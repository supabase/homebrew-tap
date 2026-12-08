class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.30/supabase_3.6.0-beta.30_darwin_arm64.tar.gz"
      sha256 "53f12de6f849160299c113f218f6e970de4f21492d58da54fb7e7aa63da2b1ce"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.30/supabase_3.6.0-beta.30_darwin_amd64.tar.gz"
      sha256 "df0605e0fe80500f4942a99d1e8aad5b8bb8d9abf8607288106cc649288a99f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.30/supabase_3.6.0-beta.30_linux_arm64.tar.gz"
      sha256 "339698d215dc0238f02775a3e1e0af3ca539730590f5ae9052a35560463ee773"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.30/supabase_3.6.0-beta.30_linux_amd64.tar.gz"
      sha256 "bcc25b34aae5a2edcad2e75fa3957f4070ffbe90d87a548e25fbb9f7389bcfa2"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
