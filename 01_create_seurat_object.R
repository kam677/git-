# 02_qc_cluster_marker.R
library(Seurat)

# 读入上一步的对象
seu <- readRDS("results/objects/seu_raw.rds")

# 质控
seu[["percent.mt"]] <- PercentageFeatureSet(seu, pattern = "^MT-")
seu <- subset(seu, subset = nFeature_RNA > 200 & nFeature_RNA < 2500 & percent.mt < 5)

# 标准化、高变基因、PCA
seu <- NormalizeData(seu)
seu <- FindVariableFeatures(seu)
seu <- ScaleData(seu)
seu <- RunPCA(seu)

# 聚类 + UMAP
seu <- FindNeighbors(seu, dims = 1:10)
seu <- FindClusters(seu, resolution = 0.5)
seu <- RunUMAP(seu, dims = 1:10)

# 找标记基因
markers <- FindAllMarkers(seu)
write.csv(markers, "results/tables/markers.csv", row.names = FALSE)

# 保存
saveRDS(seu, "results/objects/seu_final.rds")
