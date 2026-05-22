#!/bin/bash
#SBATCH -A uppmax2026-1-61
#SBATCH -p pelle
#SBATCH -c 2
#SBATCH -t 30:00:00
#SBATCH -J Braker
#SBATCH --mail-type=ALL
#SBATCH --output=/home/emeliefl/Genome-Analysis-1MB462-/Output_slurm/%x.%j.out
#SBATCH --error=/home/emeliefl/Genome-Analysis-1MB462-/Output_slurm/%x.%j.err

module load SAMtools/1.22.1-GCC-13.3.0
module load SeqKit/2.10.1

rna_c1=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/Control_1_mapped.bam
rna_c2=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/Control_2_mapped.bam
rna_c3=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/Control_3_mapped.bam
rna_h1=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/Heat_treated_42_12h_1_mapped.bam
rna_h2=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/Heat_treated_42_12h_2_mapped.bam
rna_h3=/home/emeliefl/Genome-Analysis-1MB462-/Data/Hisat2/Heat_treated_42_12h_3_mapped.bam

out_dir=/home/emeliefl/Genome-Analysis-1MB462-/Data/BRAKER
protein=/home/emeliefl/Genome-Analysis-1MB462-/Data/Protein/C_purpureus.faa

seqkit seq -m 5000 /home/emeliefl/Genome-Analysis-1MB462-/Data/Repeat/Masker/pilon.fasta.masked \
> /home/emeliefl/Genome-Analysis-1MB462-/Data/Repeat/Masker/pilon_seqkit.fasta.masked

genome=/home/emeliefl/Genome-Analysis-1MB462-/Data/Repeat/Masker/pilon_seqkit.fasta.masked


export AUGUSTUS_CONFIG_PATH=/home/emeliefl/.augustus
export AUGUSTUS_SCRIPTS_PATH=/opt/Augustus/scripts

singularity exec \
-B /home/emeliefl:/home/emeliefl \
--env AUGUSTUS_CONFIG_PATH=/home/emeliefl/.augustus \
--env AUGUSTUS_SCRIPTS_PATH=/opt/Augustus/scripts \
/crex/proj/uppmax2026-1-61/Genome_Analysis/2_Zhou_2023/braker3.sif \
braker.pl \
    --genome=$genome \
    --bam=$rna_c1,$rna_c2,$rna_c3,$rna_h1,$rna_h2,$rna_h3 \
    --softmasking \
    --species=Niphotrichum_japonicum \
    --threads=2 \
    --workingdir=$out_dir \
    --prot_seq=$protein

