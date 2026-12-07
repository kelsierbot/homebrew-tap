class PetParty < Formula
  include Language::Python::Virtualenv

  desc "Pixel pets and agent tools for the Herdr terminal"
  homepage "https://github.com/kelsierbot/pet-party-for-herdr"
  url "https://github.com/kelsierbot/pet-party-for-herdr/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f6e1650cede3943f2df1e681c99ac5d6c47d5e71271f8802d9b896295086203d"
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
