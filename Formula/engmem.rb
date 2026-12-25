class Engmem < Formula
  include Language::Python::Virtualenv

  desc "Local engineering memory for coding agents"
  homepage "https://github.com/AlejandroKolio/engmem"
  url "https://files.pythonhosted.org/packages/ac/f8/df04c4d728603258a1d2bcc700dc5ae3c78068831fb8d8caf46b6f009292/engmem-0.5.0.tar.gz"
  sha256 "5f957d331c8905283a27c36f8397569ed24b3d0af8f620f1ff908ce2f34f214c"
  license "MIT"

  depends_on "libyaml"
  depends_on "python@3.13"

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/06/ff/7841249c247aa650a76b9ee4bbaeae59370dc8bfd2f6c01f3630c35eb134/markdown_it_py-4.2.0.tar.gz"
    sha256 "04a21681d6fbb623de53f6f364d352309d4094dd4194040a10fd51833e418d49"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  def install
    venv = virtualenv_create(libexec, "python3.13", system_site_packages: false)
    venv.pip_install resources
    venv.pip_install buildpath

    (bin/"engmem").write <<~PYTHON
      #!#{opt_libexec}/bin/python -I
      import sys
      from engmem.cli import main

      sys.executable = "#{opt_libexec}/bin/python"
      sys.exit(main())
    PYTHON
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/engmem --version")
    ENV["ENGMEM_HOME"] = testpath/"memory"
    ENV["CODEX_HOME"] = testpath/"codex"
    system bin/"engmem", "install", "--agent", "codex"
    assert_match %Q(command = "#{opt_libexec}/bin/python"), (testpath/"codex/config.toml").read
    assert_match version.to_s, shell_output("#{opt_libexec}/bin/python -m engmem.cli --version")
    assert_match "0 error(s)", shell_output("#{bin}/engmem doctor --agent codex")
  end
end
