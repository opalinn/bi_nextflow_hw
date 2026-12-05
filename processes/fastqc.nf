
process fastqc {
    conda 'bioconda::fastqc'
    container 'quay.io/biocontainers/fastqc:0.12.1--hdfd78af_0'

    publishDir "${params.outdir}/fastqc", mode: 'copy'

    input:
        tuple val(sample_id), path(read1), path(read2)

    output:
        path "*_fastqc.html", emit: fastqc_html
        path "*_fastqc.zip", emit: fastqc_zip

    script:
        """
        fastqc \
            ${read1} \
            ${read2} \
            --threads ${task.cpus} \
            --outdir .
        """
}
