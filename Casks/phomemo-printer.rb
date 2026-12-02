cask "phomemo-printer" do
  version "0.1.0"
  sha256 "553e436655c8e960c3b67cfdb80501de691775e9ab433ec62779aaaafb3f2caf"

  url "https://github.com/niieani/phomemo-cli/releases/download/v#{version}/Phomemo-Printer_#{version}_macOS.zip"
  name "Phomemo Printer"
  desc "Print service and CLI for Phomemo M02 Bluetooth label printers"
  homepage "https://github.com/niieani/phomemo-cli"

  depends_on macos: ">= :sequoia"

  app "Phomemo Printer.app"
  binary "#{appdir}/Phomemo Printer.app/Contents/MacOS/phomemo-printer"

  zap trash: "~/Library/Application Support/Phomemo Printer"

  caveats <<~EOS
    Open the app once to register its print service as a login item:
      open -a "Phomemo Printer"
    The first print asks for Bluetooth permission for "Phomemo Printer".
    After upgrades the running service restarts itself on the new version.
  EOS
end
