# Code Review Skill

## Description
Thực hiện review code tự động, tìm các lỗi logic, bảo mật và tuân thủ CLAUDE.md.

## Instructions
1. Đọc diff hoặc các file được chỉ định.
2. Phân tích các tiêu chí:
   - **Correctness**: Lỗi logic, edge cases, null handling.
   - **Security**: Lỗ hổng bảo mật, hardcoded secrets.
   - **Simplicity**: Code có quá phức tạp không?
3. Trả về kết quả dưới dạng danh sách findings rõ ràng.
