#!/bin/bash
#SBATCH -A uppmax2026-1-61
#SBATCH -p pelle
#SBATCH -c 2
#SBATCH -t 22:00:00
#SBATCH -J EggNOGmapper
#SBATCH --mail-type=ALL
#SBATCH --mail-user emelie.flisberg.4062@student.uu.se
#SBATCH --output=/home/emeliefl/Genome-Analysis-1MB462-/Output_slurm/%x.%j.out
#SBATCH --error=/home/emeliefl/Genome-Analysis-1MB462-/Output_slurm/%x.%j.err

# load modules
module load eggnog-mapper/2.1.13-gfbf-2024a

input=/home/emeliefl/Genome-Analysis-1MB462-/Data/BRAKER/braker.aa
data=/sw/data/uppnex/eggNOG/5.0/rackham
gtf=/home/emeliefl/Genome-Analysis-1MB462-/Data/BRAKER/braker.gtf
out_dir=/home/emeliefl/Genome-Analysis-1MB462-/Data/EggNOGmapper

emapper.py -i $input --data_dir $data --cpu 2 --itype proteins \
--go_evidence experimental --decorate_gff $gtf -o eggnog --output_dir $out_dir
