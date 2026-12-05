
process downloader {
    conda 'bioconda::sra-tools'
    container 'quay.io/biocontainers/sra-tools:3.2.1--h4304569_0'

    input:
        val sample_id

    output:
        tuple val(sample_id),
              path("${sample_id}_1.fastq.gz"),
              path("${sample_id}_2.fastq.gz"),
              emit: fastq_files

    script:
        """
        fasterq-dump \
            --split-files \
            --threads ${task.cpus} \
            ${sample_id}

        gzip -f ${sample_id}_1.fastq
        gzip -f ${sample_id}_2.fastq
        """
}
