#!/usr/bin/env nextflow

include { downloader } from './processes/downloader.nf'
include { fastqc } from './processes/fastqc.nf'
include { trimming } from './processes/trimming.nf'

workflow {
    main:
        if (!params.sample_id) {
            error "Please provide SRA accession using --sample_id"
        }

        sample_id_ch = Channel.of(params.sample_id)

        downloader(sample_id_ch)

        fastqc(downloader.out.fastq_files)
        trimming(downloader.out.fastq_files)
}
