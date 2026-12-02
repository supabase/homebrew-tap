class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.7/supabase_3.6.0-beta.7_darwin_arm64.tar.gz"
      sha256 "a609632a1744ff3e02d223219ae13ed7ba4b6cbeece683acedb192fb51e1481f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.7/supabase_3.6.0-beta.7_darwin_amd64.tar.gz"
      sha256 "cab4ad9b5274a4397b707917558a4066d28467a3e19084b820aad00a576c4ceb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.7/supabase_3.6.0-beta.7_linux_arm64.tar.gz"
      sha256 "6c4effb02d8dca328f1f3beb7a85144bb9901cedc2382ea182e388207845ca4b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.7/supabase_3.6.0-beta.7_linux_amd64.tar.gz"
      sha256 "fad071ee4ae26145f231624b9f8116791bf4a87c9653302c091d5601f1c4cb84"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
