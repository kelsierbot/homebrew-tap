class PetParty < Formula
  include Language::Python::Virtualenv

  desc "Pixel pets and agent tools for the Herdr terminal"
  homepage "https://github.com/kelsierbot/pet-party-for-herdr"
  url "https://github.com/kelsierbot/pet-party-for-herdr/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "1884d9bdcc10c527d121cd3bd5c509a0eea955b9c480f6366997a6bb3056e5ea"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      Pet Party is terminal only. It needs Herdr TUI (the `herdr` terminal
      program) and does not work with any Herdr desktop or phone GUI app.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pet-party --version")
    assert_match "--plain", shell_output("#{bin}/pet-party demo --help")
    assert_match "PET PARTY / AGENT LOG", shell_output("#{bin}/pet-party demo --plain")
  end
end
