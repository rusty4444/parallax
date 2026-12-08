#ifndef RUNNER_CLIPBOARD_FILES_H_
#define RUNNER_CLIPBOARD_FILES_H_

#include <windows.h>

#include <shellapi.h>

#include <string>
#include <vector>

// Paths of the files on the clipboard (CF_HDROP: files copied in Explorer),
// at most |max_files|. Folders and paths that no longer exist are left out.
// Opens none of the files. Empty when the clipboard holds no files.
// Header-only so tests/clipboard_files_test.cpp exercises this exact code.
inline std::vector<std::wstring> ReadClipboardFiles(HWND hwnd,
                                                    size_t max_files) {
  std::vector<std::wstring> files;
  if (!IsClipboardFormatAvailable(CF_HDROP) || !OpenClipboard(hwnd)) {
    return files;
  }
  if (HANDLE data = GetClipboardData(CF_HDROP)) {
    const HDROP drop = static_cast<HDROP>(data);
    const UINT count = DragQueryFileW(drop, 0xFFFFFFFF, nullptr, 0);
    for (UINT i = 0; i < count && files.size() < max_files; i++) {
      const UINT length = DragQueryFileW(drop, i, nullptr, 0);
      if (length == 0) continue;
      std::vector<wchar_t> buffer(length + 1);
      if (DragQueryFileW(drop, i, buffer.data(), length + 1) != length) {
        continue;
      }
      const DWORD attributes = GetFileAttributesW(buffer.data());
      if (attributes == INVALID_FILE_ATTRIBUTES ||
          (attributes & FILE_ATTRIBUTE_DIRECTORY)) {
        continue;
      }
      files.emplace_back(buffer.data(), length);
    }
  }
  CloseClipboard();
  return files;
}

#endif  // RUNNER_CLIPBOARD_FILES_H_
