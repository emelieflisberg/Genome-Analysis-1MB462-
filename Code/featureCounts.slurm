#!/bin/bash
#SBATCH -A uppmax2026-1-61
#SBATCH -p pelle
#SBATCH -c 2
#SBATCH -t 18:00:00
#SBATCH -J featureCounts
#SBATCH --mail-type=ALL
#SBATCH --mail-user emelie.flisberg.4062@student.uu.se
#SBATCH --output=/home/emeliefl/Genome-Analysis-1MB462-/Output_slurm/%x.%j.out
#SBATCH --error=/home/emeliefl/Genome-Analysis-1MB462-/Output_slurm/%x.%j.err

# load modules
module load Subread/2.1.1-GCC-13.3.0

annotation=/home/emeliefl/Genome-Analysis-1MB462-/Data/BRAKER/braker.gtf
out=/home/emeliefl/Genome-Analysis-1MB462-/Data/featureCounts/counts.txt
mapped=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/*.bam

featureCounts -T 2 -a $annotation -g gene_id -o $out -p --countReadPairs -t exon $mapped


