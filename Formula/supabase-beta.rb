class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.24/supabase_3.6.0-beta.24_darwin_arm64.tar.gz"
      sha256 "826cdef267789f61642d03b521862e8c7bed5434ee9d69387dc2ec961f4f0a71"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.24/supabase_3.6.0-beta.24_darwin_amd64.tar.gz"
      sha256 "955a26000d61252db44fcc6f9f60a1b03362d74f1d6aee287a95a9d345c00be1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.24/supabase_3.6.0-beta.24_linux_arm64.tar.gz"
      sha256 "f956d740a5b93f92543c970cf93726b548a8ffc68e474e1b07e4ee9d5fafa7d4"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.24/supabase_3.6.0-beta.24_linux_amd64.tar.gz"
      sha256 "1727a251d745726ac73b292bebb9ed3d3bbdcc0116d483f736bfdfeb75da9ccb"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
