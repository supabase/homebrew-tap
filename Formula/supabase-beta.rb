class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.36/supabase_3.6.0-beta.36_darwin_arm64.tar.gz"
      sha256 "c6d791fa16f043d7df706b01d160ef7a8dbabd57cba3f894ffc0ce25f0180969"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.36/supabase_3.6.0-beta.36_darwin_amd64.tar.gz"
      sha256 "652af224874d1e8bf809e91793b3610d271d79c652ab40fc19fcaec56de61906"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.36/supabase_3.6.0-beta.36_linux_arm64.tar.gz"
      sha256 "59171eb31018ade224645c85af400e3649cfa438a8b784454304cd80c1813b59"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.36/supabase_3.6.0-beta.36_linux_amd64.tar.gz"
      sha256 "21fea3484476c5828835455179a076e7df22257a9936578a9e00eff8ed9cff3c"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
