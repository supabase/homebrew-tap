class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.10/supabase_3.7.0-beta.10_darwin_arm64.tar.gz"
      sha256 "1bccb340367fdb8dd83f9881c4880f7232856240796e4367ef25d4b076103475"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.10/supabase_3.7.0-beta.10_darwin_amd64.tar.gz"
      sha256 "8c71159f99abb7be5560abe63860b9e11843cd200e8ed922d08435f0abef69b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.10/supabase_3.7.0-beta.10_linux_arm64.tar.gz"
      sha256 "07e12e26d02f9d1afc9130dd59119a9f56a6f99ccc4fecfe73865a58da6ab785"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.10/supabase_3.7.0-beta.10_linux_amd64.tar.gz"
      sha256 "14cb7136d85469b2141e376489e60df20435761823b848340a3fb0753d1130ee"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
