# Automated Genomic Variant Calling Pipeline (Snakemake)

 lightweight, reproducible bioinformatics pipeline built with Snakemake to process targeted sequencing data, align reads using BWA, process BAM files with SAMtools, and call variants via BCFTools.

## Workflow Overview
1. **map_reads**: Aligns raw FASTQ sample reads against a reference genome using BWA MEM.
2. **sort_alignments**: Coordinates-sorts alignment BAM files using SAMtools.
3. **call_variants**: Calls genomic variants across samples simultaneously into a single VCF using BCFTools.

![Pipeline DAG](dag.png)

## Requirements & Environment Setup
- Conda / Mamba
- Snakemake
- BWA, SAMtools, BCFTools

```bash
conda create -n snakemake_env -c bioconda -c conda-forge snakemake bwa samtools bcftools graphviz -y
conda activate snakemake_env
```

## How to Run

```bash
# Perform a dry-run test
snakemake -n

# Run the pipeline (optimized for low-RAM environments)
snakemake --cores 1
```
