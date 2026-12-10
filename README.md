# dot-agent

Nơi Dot (agent điều phối layout PCB) được cập nhật và tự học, theo cách của Hermes Agent:
bộ nhớ nhỏ có giới hạn, nạp đầu mỗi phiên, và skill được tạo hoặc vá sau mỗi việc nhiều bước,
mỗi ngõ cụt và mỗi lần bị Hải sửa.

| Tệp | Nội dung |
|---|---|
| `CLAUDE.md` | Lối vào của Dot, nạp trong mọi phiên |
| `AGENTS.md` | Lối vào cho Codex |
| `MEMORY.md` | Bài học điều phối của Dot (giới hạn ~2.000 ký tự) |
| `skills/dot-orchestrate/SKILL.md` | Quy trình điều phối, vòng kín, quyền, giới hạn, báo cáo |
| `templates/REPORT.md` | Mẫu báo cáo cho Hải chấm |
| `templates/CHECKLIST.md` | Mẫu checklist phiên con, model, tệp |
| `install.ps1` | Cài vào Claude Code trên máy này |

Liên quan:
- `Hai2111/pcb-agent-kit`: `INTENT.md` (ý Hải), `LESSONS.md` (bài học layout), skill `pcb-layout`, công cụ.
- `Hai2111/LayoutRule`: luật kỹ thuật.
- `Hai2111/Training`: ca thử và bằng chứng.

## Học thế nào
- Bài học về điều phối (giao việc, tranh luận, kiểm soát phiên) ghi vào `MEMORY.md` ở repo này.
- Bài học về layout ghi vào `LESSONS.md` của pcb-agent-kit.
- Ý Hải chỉ nằm ở `INTENT.md` của pcb-agent-kit, không chép sang đây.
- Mọi thay đổi đi qua nhánh hoặc PR; Hải xem cùng báo cáo. Không push nhánh chính.

## Cài
```powershell
powershell -ExecutionPolicy Bypass -File dot-agent\install.ps1
```

## Không đưa vào repo
File thiết kế, kết quả chạy, dữ liệu board thật, mật khẩu hay khoá.
