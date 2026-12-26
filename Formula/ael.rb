class Ael < Formula
  include Language::Python::Virtualenv

  desc "Universal Hybrid Frontier Context & API Accelerator powered by ISOM-R2"
  homepage "https://github.com/prannesshkva/ael"
  url "https://files.pythonhosted.org/packages/36/07/f9600dca48a583334adb3d1c5410e575034b6231cf08742ce15ee9f8982c/ael_engine-2.3.1.tar.gz"
  sha256 "bd4fa270b319619bbb8ae5a5f0b7e1251aa5a9edf468175332aa1affd0b16426"
  license "AGPL-3.0-or-later"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/pip", "install", "--no-cache-dir", "."
    bin.install_symlink libexec/"bin/ael"
  end

  test do
    output = shell_output("#{bin}/ael info")
    assert_match "2.3.1", output
  end
end
