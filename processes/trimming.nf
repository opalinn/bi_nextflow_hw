
process trimming {
    conda 'bioconda::fastp'
    container 'quay.io/biocontainers/fastp:0.23.4--h5f740d0_0'

    publishDir "${params.outdir}/trimmed", mode: 'copy'

    input:
        tuple val(sample_id), path(read1), path(read2)

    output:
        tuple val(sample_id),
              path("${sample_id}_R1.trimmed.fastq.gz"),
              path("${sample_id}_R2.trimmed.fastq.gz"),
              emit: trimmed_reads

        path "${sample_id}_fastp.html", emit: fastp_html
        path "${sample_id}_fastp.json", emit: fastp_json

    script:
        """
        fastp \
            --in1 ${read1} \
            --in2 ${read2} \
            --out1 ${sample_id}_R1.trimmed.fastq.gz \
            --out2 ${sample_id}_R2.trimmed.fastq.gz \
            --html ${sample_id}_fastp.html \
            --json ${sample_id}_fastp.json \
            --thread ${task.cpus}
        """
}
