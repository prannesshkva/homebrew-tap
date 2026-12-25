class Ael < Formula
  include Language::Python::Virtualenv

  desc "Universal Hybrid Frontier Context & API Accelerator powered by ISOM-R2"
  homepage "https://github.com/prannesshkva/ael"
  url "https://files.pythonhosted.org/packages/0e/cd/49c0e2e81cd86054823078863fe71fe0b84e87c14670e07f87d1a8f47874/ael_engine-2.0.0.tar.gz"
  sha256 "24dba494a1dad8474e7f1a3a7e4317a62fc914009c64a5f8aab950dd9ef86746"
  license "AGPL-3.0-or-later"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/pip", "install", "--no-cache-dir", "."
    bin.install_symlink libexec/"bin/ael"
  end

  test do
    output = shell_output("#{bin}/ael info")
    assert_match "2.0.0", output
  end
end
