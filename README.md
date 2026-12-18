# Sàng lọc ảo kết hợp học máy

Tìm phân tử ứng viên ức chế EGFR, một protein đích liên quan đến ung thư.

Đồ án: Nguyễn Khánh Linh (2452672) · Đặng Trần Bảo Trân (2453280)
GVHD: PGS. TS. Trần Thị Thu Hạnh

## Tiến độ

| Bước | Nội dung | Trạng thái |
| --- | --- | --- |
| 0 | Môi trường tính toán | Xong |
| 1–2 | Chuẩn bị protein | Xong |
| 3 | Kiểm chứng redocking | Đạt, RMSD 1,42 Å |
| 4 | Sàng lọc hàng loạt | Chưa bắt đầu |
| 5–6 | Thu thập và làm sạch dữ liệu ChEMBL | Xong, 10.407 phân tử |
| 7–8 | Descriptor và mô hình học máy | Chưa bắt đầu |
| 9 | Kết hợp điểm docking và xác suất ML | Chưa bắt đầu |
| 10 | Kiểm chứng bằng decoy | Chưa bắt đầu |

## Protein đích

| Thông số | Giá trị |
| --- | --- |
| Protein | EGFR, miền tyrosine kinase |
| Mã PDB | 1M17 |
| Chuỗi | A |
| Độ phân giải | 2,60 Å |
| Ligand tinh thể | AQ4 (erlotinib) |
| Tâm hộp docking | (21,857 · 0,260 · 52,761) |
| Kích thước hộp | 18 × 18 × 18 Å |

Redocking ligand tinh thể cho RMSD 1,42 Å so với cấu trúc thực nghiệm, dưới
ngưỡng 2,0 Å. Hình kiểm chứng: results/redock_overlay.png

Receptor chính thức là protein/receptor_mk.pdbqt, chuẩn bị bằng Meeko với
tùy chọn --default_altloc A. File protein/receptor.pdbqt (bản Open Babel)
không được đưa lên repo vì chứa cả hai cấu dạng của Cys751 và Asp831,
khiến grid bị sai.

## Dữ liệu

Nguồn: ChEMBL, target CHEMBL203 (EGFR người). Từ 58.847 bản ghi hoạt tính,
sau khi lọc IC50, đơn vị nM, quan hệ chính xác, assay binding, rồi gộp
trung vị theo phân tử, còn 10.407 phân tử.

| | Giá trị |
| --- | --- |
| Tổng số phân tử | 10.407 |
| Active (pIC50 ≥ 6,0) | 7.898 (75,9%) |
| Inactive | 2.509 (24,1%) |
| Khoảng pIC50 | 4,00 – 11,00 |

Tập chính thức là data/processed/chembl_egfr_clean_qc.csv

Bản chembl_egfr_clean.csv giữ để đối chiếu nhưng không dùng để chạy: nó
chứa giá trị bất khả thi về mặt vật lý, cao nhất là pIC50 = 17,30 tương
đương IC50 khoảng 5 attomolar.

## Môi trường

Dựng bằng Miniforge (conda 26.9.4), kênh conda-forge.

    conda env create -f environment.yml
    conda activate vs-ml

| Phần mềm | Phiên bản |
| --- | --- |
| Python | 3.11 |
| AutoDock Vina | 1.2.7 |
| Meeko | 0.8.0 |
| RDKit | 2026.03.1 |
| Open Babel | 3.2.1 |

RDKit bị ghim ở 2026.03.1 vì Vina 1.2.7 trên conda-forge biên dịch với
boost 1.86, trong khi RDKit 2026.09 cần boost 1.90. Hai gói loại trừ nhau.
Ghim lại để hai máy trong nhóm tính descriptor bằng cùng một phiên bản.

File environment-lock.yml là bản xuất đầy đủ từ conda env export, dùng để
truy nguyên chính xác số hiệu build của từng gói.

## Cấu trúc thư mục

    data/processed/   du lieu ChEMBL da lam sach
    protein/          receptor, ligand tham chieu, cau hinh Vina
    docking/          ket qua docking
    scripts/          script PyMOL
    notebooks/        notebook xu ly du lieu
    results/          hinh dung cho bao cao
