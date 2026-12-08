// Native check of ../clipboard_files.h against a real CF_HDROP clipboard.
//
// Build and run from a Visual Studio developer prompt:
//   cl /nologo /EHsc /std:c++17 /W4 /DUNICODE /D_UNICODE
//      clipboard_files_test.cpp /Fe:clipboard_files_test.exe
//      /link shell32.lib user32.lib
//   clipboard_files_test.exe
//
// It REPLACES the clipboard of the window station it runs in. Run it over
// SSH or from a service session (their clipboard is not the signed-in
// user's), never on a desktop whose clipboard matters.
#include "../clipboard_files.h"

#include <shlobj.h>

#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

namespace {

int failures = 0;

void Check(bool ok, const char* what) {
  std::printf("%s %s\n", ok ? "PASS" : "FAIL", what);
  if (!ok) failures++;
}

void MakeFile(const std::wstring& path) {
  HANDLE file = CreateFileW(path.c_str(), GENERIC_WRITE, 0, nullptr,
                            CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
  if (file == INVALID_HANDLE_VALUE) return;
  DWORD written = 0;
  ::WriteFile(file, "x", 1, &written, nullptr);
  CloseHandle(file);
}

// Puts |paths| on the clipboard the way Explorer's Copy does.
bool SetClipboardFiles(const std::vector<std::wstring>& paths) {
  size_t chars = 1;  // Final terminator of the double-null list.
  for (const auto& path : paths) chars += path.size() + 1;
  HGLOBAL memory = GlobalAlloc(GMEM_MOVEABLE | GMEM_ZEROINIT,
                               sizeof(DROPFILES) + chars * sizeof(wchar_t));
  if (!memory) return false;
  auto* drop = static_cast<DROPFILES*>(GlobalLock(memory));
  drop->pFiles = sizeof(DROPFILES);
  drop->fWide = TRUE;
  auto* out = reinterpret_cast<wchar_t*>(reinterpret_cast<BYTE*>(drop) +
                                         sizeof(DROPFILES));
  for (const auto& path : paths) {
    std::memcpy(out, path.c_str(), (path.size() + 1) * sizeof(wchar_t));
    out += path.size() + 1;
  }
  GlobalUnlock(memory);
  if (!OpenClipboard(nullptr)) {
    GlobalFree(memory);
    return false;
  }
  EmptyClipboard();
  const bool ok = SetClipboardData(CF_HDROP, memory) != nullptr;
  if (!ok) GlobalFree(memory);
  CloseClipboard();
  return ok;
}

bool SetClipboardText(const wchar_t* text) {
  const size_t bytes = (wcslen(text) + 1) * sizeof(wchar_t);
  HGLOBAL memory = GlobalAlloc(GMEM_MOVEABLE, bytes);
  if (!memory) return false;
  std::memcpy(GlobalLock(memory), text, bytes);
  GlobalUnlock(memory);
  if (!OpenClipboard(nullptr)) {
    GlobalFree(memory);
    return false;
  }
  EmptyClipboard();
  const bool ok = SetClipboardData(CF_UNICODETEXT, memory) != nullptr;
  if (!ok) GlobalFree(memory);
  CloseClipboard();
  return ok;
}

}  // namespace

int main() {
  wchar_t temp[MAX_PATH];
  GetTempPathW(MAX_PATH, temp);
  const std::wstring root = std::wstring(temp) + L"parallax-clipboard-test-" +
                            std::to_wstring(GetCurrentProcessId());
  CreateDirectoryW(root.c_str(), nullptr);
  // A non-ASCII name: the paths must come back as UTF-16, not ANSI.
  const std::wstring video = root + L"\\holiday caf\u00e9 \u65e5\u672c.mp4";
  const std::wstring document = root + L"\\notes.pdf";
  const std::wstring folder = root + L"\\folder";
  const std::wstring missing = root + L"\\gone.txt";
  MakeFile(video);
  MakeFile(document);
  CreateDirectoryW(folder.c_str(), nullptr);

  Check(SetClipboardText(L"C:\\Windows\\win.ini"), "text set on clipboard");
  Check(ReadClipboardFiles(nullptr, 10).empty(), "path text is not a file");

  Check(SetClipboardFiles({video, folder, missing, document}),
        "CF_HDROP set on clipboard");
  auto files = ReadClipboardFiles(nullptr, 10);
  Check(files.size() == 2 && files[0] == video && files[1] == document,
        "files listed in order; folder and missing path skipped");
  Check(ReadClipboardFiles(nullptr, 10) == files,
        "reading leaves the clipboard unchanged");
  files = ReadClipboardFiles(nullptr, 1);
  Check(files.size() == 1 && files[0] == video, "limit applied");

  if (OpenClipboard(nullptr)) {
    EmptyClipboard();
    CloseClipboard();
  }
  Check(ReadClipboardFiles(nullptr, 10).empty(), "empty clipboard");

  DeleteFileW(video.c_str());
  DeleteFileW(document.c_str());
  RemoveDirectoryW(folder.c_str());
  RemoveDirectoryW(root.c_str());
  std::printf("%s\n", failures ? "FAILED" : "ALL PASSED");
  return failures ? 1 : 0;
}
