if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

library(DESeq2)
library(ggplot2)
library(dplyr)
library(tidyr)


setwd("~/Library/Mobile Documents/com~apple~CloudDocs/genome analysis")
getwd()

# import counts matrix
counts <- read.table("counts_final.txt", header=TRUE, row.names=1, sep = "\t")
head(counts)
dim(counts)

colnames(counts) <- c(
  "Control_1",
  "Control_2",
  "Control_3",
  "Heat_1",
  "Heat_2",
  "Heat_3"
)

# create metadata
meta <- data.frame(
  row.names=colnames(counts),
  condition = c(
    "Control",
    "Control",
    "Control",
    "Heat",
    "Heat",
    "Heat"
  )
)

all(colnames(counts) == rownames(meta))

# create DESeq dataset
dds <- DESeqDataSetFromMatrix(countData=counts,
                              colData=meta,
                              design = ~ condition)


# remove low-count reads
dds <- dds[rowSums(counts(dds)) > 10, ]

# run deseq2
dds <-DESeq(dds)

# extract results
res <- results(dds)
head(res)
summary(res)

# sort by significance
resOrdered <- res[order(res$padj), ]
head(resOrdered)

# save
write.csv(
  as.data.frame(resOrdered),
  file = "DESeq2_results.csv"
)

# statistically and biologically significant
sig <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) >=1), ]
head(sig)
up <- sig[sig$log2FoldChange > 0, ]
down <- sig[sig$log2FoldChange < 0, ]

sig <- sig[order(sig$padj, -abs(sig$log2FoldChange)), ]
up <- up[order(-abs(up$log2FoldChange)), ]
down <- down[order(-abs(down$log2FoldChange)), ]

nrow(sig)
nrow(up)
nrow(down)

write.csv(
  as.data.frame(sig),
  file = "DESeq2_sig_genes.csv"
)