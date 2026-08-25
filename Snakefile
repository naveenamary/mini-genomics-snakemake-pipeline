# -------------------------------------------------------------
# 1. DEFINE SAMPLES
# Tells Snakemake which sample files to look for in data/samples/
# -------------------------------------------------------------
SAMPLES = ["A", "B", "C"]

# -------------------------------------------------------------
# 2. TARGET RULE (rule all)
# Specifies the FINAL output file(s) you want to generate.
# -------------------------------------------------------------
rule all:
    input:
        "results/calls/all.vcf"

# -------------------------------------------------------------
# 3. STEP 1: ALIGNMENT
# Maps raw FASTQ reads to the reference genome using BWA.
# -------------------------------------------------------------
rule map_reads:
    input:
        ref = "data/genome.fa",
        reads = "data/samples/{sample}.fastq"
    output:
        "results/mapped/{sample}.bam"
    shell:
        "bwa mem {input.ref} {input.reads} | samtools view -Sb - > {output}"

# -------------------------------------------------------------
# 4. STEP 2: SORTING
# Sorts the BAM file by genomic coordinates using SAMtools.
# -------------------------------------------------------------
rule sort_alignments:
    input:
        "results/mapped/{sample}.bam"
    output:
        "results/mapped/{sample}.sorted.bam"
    shell:
        "samtools sort -o {output} {input}"

# -------------------------------------------------------------
# 5. STEP 3: VARIANT CALLING
# Combines all sorted BAM files to call mutations using BCFTools.
# -------------------------------------------------------------
rule call_variants:
    input:
        ref = "data/genome.fa",
        bams = expand("results/mapped/{sample}.sorted.bam", sample=SAMPLES)
    output:
        "results/calls/all.vcf"
    shell:
        "bcftools mpileup -f {input.ref} {input.bams} | bcftools call -mv -o {output}"
