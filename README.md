# Nextflow HW

## How to run

Estimated time: up to 5 minutes

Data: WGS of Influenza virus A SRR42156065

1. Local run
```bash
nextflow run main.nf -profile <docker/conda> --sample_id SRR42156065
```

2. Run from GitHub
```bash
nextflow run opalinn/bi_nextflow_hw -profile <docker/conda> --sample_id SRR42156065
```
