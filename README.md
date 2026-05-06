# GeneExt

Docker container for [GeneExt](https://github.com/sebepedroslab/GeneExt), a tool that extends gene models from 3'-biased scRNA-seq alignments to improve transcript quantification.

## Citation

Zolotarov G, Grau-Bove X, Sebe-Pedros A. GeneExt: a gene model extension tool for enhanced single-cell RNA-seq analysis. *Bioinformatics*. 2026;42(3):btag094. doi:10.1093/bioinformatics/btag094

## Container

```bash
docker pull picotainers/geneext:latest
```

## Usage

Show help:

```bash
docker run --rm picotainers/geneext:latest --help
```

Run the bundled upstream test dataset:

```bash
docker run --rm -v "$PWD:/work" picotainers/geneext:latest \
  -g /opt/GeneExt/test_data/annotation.gtf \
  -b /opt/GeneExt/test_data/alignments.bam \
  -o /work/result.gtf \
  --force \
  --orphan
```

## Notes

- Upstream release pinned: `v1.0.0`
- The image includes `bedtools`, `samtools`, `macs2`, and the minimal R runtime required by upstream plotting scripts.
- Output reports are written next to the requested output GTF.
