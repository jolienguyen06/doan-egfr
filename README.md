# Sàng lọc ảo kết hợp học máy

Đồ án: Nguyễn Khánh Linh (2452672) · Đặng Trần Bảo Trân (2453280)
GVHD: PGS. TS. Trần Thị Thu Hạnh

## Môi trường

Dựng bằng miniforge (conda 26.9.4), kênh conda-forge.

    conda env create -f environment.yml
    conda activate vs-ml

Phiên bản công cụ (macOS, Apple Silicon):

| Công cụ | Phiên bản |
| --- | --- |
| Python | 3.11.18 |
| RDKit | 2026.03.1 |
| AutoDock Vina | 1.2.7 |
| Open Babel | 3.2.1 |
| PyMOL | 3.1.0 (open-source) |
| scikit-learn | 1.9.1 |

RDKit không dùng bản mới nhất (2026.09) vì Vina 1.2.7 trên conda-forge được biên dịch với boost 1.86, còn RDKit 2026.09 cần boost 1.90 — hai gói không dùng chung được một phiên bản boost. Conda chọn RDKit 2026.03.1 để tương thích. Phiên bản này cố định trong suốt đồ án vì descriptor và fingerprint do RDKit sinh ra.

`environment-lock.yml` ghi đầy đủ từng gói trên máy macOS, dùng để đối chiếu khi kết quả hai máy lệch nhau. Không dựng lại môi trường Windows từ file này.
