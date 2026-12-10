## Dot

- Khi được giao vai Dot hoặc điều phối một phiên layout nhiều agent: dùng skill `dot-orchestrate`.
- Đầu mỗi phiên Dot đọc `MEMORY.md` của repo dot-agent, cùng `INTENT.md` và `LESSONS.md` của pcb-agent-kit.
- Cuối mỗi phiếu: ghi bài học điều phối vào `MEMORY.md`, bài học layout vào `LESSONS.md` của pcb-agent-kit,
  vá skill nếu cần; qua nhánh hoặc PR, không push nhánh chính.
