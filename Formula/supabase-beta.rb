class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.22/supabase_3.8.0-beta.22_darwin_arm64.tar.gz"
      sha256 "ade69b5641c52bf0a9827448f4708997a13b24d6c75730652dd085ac9e321051"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.22/supabase_3.8.0-beta.22_darwin_amd64.tar.gz"
      sha256 "60630e34b42e8472522189dd4d188c5ff3482f46ab175aa703a09d93394996ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.22/supabase_3.8.0-beta.22_linux_arm64.tar.gz"
      sha256 "951fa4dc31822ec1836238003c5c757151d124a7cd8f9ef48cb1823a5c9e8950"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.22/supabase_3.8.0-beta.22_linux_amd64.tar.gz"
      sha256 "1571f27165fe79ac3f31d515478f1a53d06f5b77a1eb56017e5c4f6b37192978"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
