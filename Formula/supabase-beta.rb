class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.13/supabase_3.7.0-beta.13_darwin_arm64.tar.gz"
      sha256 "a93d7150a18b15864baec84b06dfe4634b0d781e06127d479743642a4dbfadd6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.13/supabase_3.7.0-beta.13_darwin_amd64.tar.gz"
      sha256 "a055ab74e3c6ce173eb9c4ca6a07c6ed8c6f9c8c7687349b1b62238835025005"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.13/supabase_3.7.0-beta.13_linux_arm64.tar.gz"
      sha256 "5caf0edade158e27a74b219c2aa937da2a64a40f9680fc80b9e6dc104564af3c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.13/supabase_3.7.0-beta.13_linux_amd64.tar.gz"
      sha256 "d6ca5900162c227b35c4dde0370a517cb82dee9a1d1ae020443b0a80cf5bfe94"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
