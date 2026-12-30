# Virtual Screening with Machine Learning for EGFR

Finding candidate inhibitors of EGFR, a protein target implicated in cancer.

Undergraduate project — Nguyen Khanh Linh (2452672) · Dang Tran Bao Tran (2453280)
Supervisor: Assoc. Prof. Dr. Tran Thi Thu Hanh
Faculty of Applied Science, Ho Chi Minh City University of Technology (HCMUT), VNU-HCM

*Bản tiếng Việt ở phần dưới / Vietnamese version below.*

## Progress

| Step | Work | Status |
| --- | --- | --- |
| 0 | Computational environment | Done |
| 1–2 | Protein preparation | Done |
| 3 | Redocking validation | Passed, RMSD 1.42 Å |
| 4 | Large-scale screening | Not started |
| 5–6 | ChEMBL data collection and cleaning | Done, 10,407 molecules |
| 7–8 | Descriptors and machine learning model | Not started |
| 9 | Combining docking score with ML probability | Not started |
| 10 | Decoy validation | Not started |

The project is split into two parallel branches. Branch A (protein and docking)
is run by Khanh Linh; branch B (activity data and machine learning) by Bao Tran.

## Target protein

| Parameter | Value |
| --- | --- |
| Protein | EGFR, tyrosine kinase domain |
| PDB ID | 1M17 |
| Chain | A |
| Resolution | 2.60 Å |
| Crystal ligand | AQ4 (erlotinib) |
| Docking box centre | (21.857, 0.260, 52.761) |
| Box size | 18 × 18 × 18 Å |

Redocking the crystal ligand gives an RMSD of 1.42 Å against the experimental
pose, below the 2.0 Å acceptance threshold. Validation figure:
`results/redock_overlay.png`

The reference receptor is `protein/receptor_mk.pdbqt`, prepared with Meeko using
`--default_altloc A`. The Open Babel version, `protein/receptor.pdbqt`, is kept
out of the repository: it retains both alternate conformations of Cys751 and
Asp831, which corrupts the docking grid.

## Data

Source: ChEMBL, target CHEMBL203 (human EGFR). From 58,847 raw activity records,
filtering for IC50, nanomolar units, exact relations and binding assays, then
taking the median per molecule, leaves 10,407 molecules.

| | Value |
| --- | --- |
| Total molecules | 10,407 |
| Active (pIC50 ≥ 6.0) | 7,898 (75.9%) |
| Inactive | 2,509 (24.1%) |
| pIC50 range | 4.00 – 11.00 |

The working set is `data/processed/chembl_egfr_clean_qc.csv`.

`chembl_egfr_clean.csv` is kept for comparison but is not used for analysis: it
contains physically implausible values, the highest being pIC50 = 17.30, which
corresponds to an IC50 of roughly 5 attomolar.

Two cautions when using this dataset. 184 molecules have disconnected SMILES
(salt forms containing `.`), so the largest fragment must be extracted before
generating 3D structures for docking. The 3:1 class imbalance toward actives
means accuracy is not a suitable evaluation metric.

## Environment

Built with Miniforge (conda 26.9.4) from the conda-forge channel.

    conda env create -f environment.yml
    conda activate vs-ml

| Software | Version |
| --- | --- |
| Python | 3.11 |
| AutoDock Vina | 1.2.7 |
| Meeko | 0.8.0 |
| RDKit | 2026.03.1 |
| Open Babel | 3.2.1 |

RDKit is pinned at 2026.03.1 because AutoDock Vina 1.2.7 on conda-forge is built
against Boost 1.86, while RDKit 2026.09 requires Boost 1.90; the two packages are
mutually exclusive. Pinning also ensures both machines in the group compute
descriptors with the same version. The group works across macOS and Windows.

`environment-lock.yml` is a full `conda env export`, kept so that the exact build
number of every package can be traced.

## Repository layout

    data/processed/   cleaned ChEMBL data
    protein/          receptor, reference ligand, Vina configuration
    docking/          docking results
    scripts/          PyMOL scripts
    notebooks/        data processing notebooks
    results/          figures for the report
    handover/         handover notes between branches

---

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

Hai lưu ý khi dùng tập dữ liệu này: 184 phân tử có SMILES rời (dạng muối,
chứa dấu `.`), phải tách lấy mảnh lớn nhất trước khi sinh cấu trúc 3D cho
docking; lệch lớp 3:1 nghiêng về active nên không dùng accuracy để đánh giá
mô hình.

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
    handover/         ghi chu ban giao giua hai nhanh
