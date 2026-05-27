# GhostCallAI — SwiftUI (Xcode)

## Mở project

```bash
open GhostCallAI.xcodeproj
```

Signing → chọn **Team** → **⌘R**

## Cấu trúc chuẩn Xcode / Swift

```
GhostCallAI.xcodeproj
GhostCallAI/                          ← Target folder (trùng tên app)
├── App/                              ← Entry point & điều hướng
│   ├── GhostCallAIApp.swift          @main
│   ├── RootView.swift
│   └── AppState.swift                ObservableObject toàn app
├── Resources/                        ← Không compile
│   ├── Assets.xcassets
│   └── Info.plist
├── Core/                             ← Logic & dữ liệu dùng chung
│   ├── Theme/
│   │   └── AppTheme.swift
│   ├── Models/
│   │   ├── User.swift
│   │   ├── CallModels.swift
│   │   ├── ChatModels.swift
│   │   └── AppRoute.swift
│   └── Services/
│       ├── AuthService.swift
│       ├── ChatService.swift
│       ├── ScheduleService.swift
│       └── MockData.swift
├── Features/                         ← Theo màn hình / module
│   ├── Auth/
│   ├── Home/
│   ├── Call/
│   ├── Chat/
│   └── Profile/
└── Shared/                           ← UI tái sử dụng
    └── Components/
```

**Quy ước:**
- `App/` — khởi động app, routing, state global
- `Core/` — models, services, theme (không phụ thuộc UI cụ thể)
- `Features/` — mỗi folder = 1 tính năng (Views của feature đó)
- `Shared/` — components dùng nhiều feature
- `Resources/` — asset, plist (Xcode group màu vàng)

## Thêm file mới

1. Tạo file đúng folder (vd. `Features/Settings/SettingsView.swift`)
2. Chạy:

```bash
python scripts/generate_ghost_xcodeproj.py
```

3. Mở lại project trong Xcode

## Luồng MVP

Splash → Login/Register → Home → Lịch gọi / Demo call → Incoming → Có/Không → Chat hoặc Kết thúc

**Demo:** Home →「Mô phỏng cuộc gọi ngay」hoặc nút phone tab bar.

## Login mock

Email/username + mật khẩu ≥ 6 ký tự.
