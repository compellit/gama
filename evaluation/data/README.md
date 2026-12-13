# Scansion evaluation data

Manually annotated metrical scansion of 19th-century Galician poetry, used to develop and evaluate Gama. The files are published as they were used, without cleanup: column names, spelling and OCR errors in the line text are as in the files used in development and evaluation.

## Files

| File | Lines | Use |
|---|---|---|
| `gl_scansion_gold_test_010_corr.tsv` | 800 | Test set, gold standard |
| `merged_df_test_010.tsv` | 800 | Test set, metadata (same lines in the same order) |
| `gl_scansion_gold_devtest_006.tsv` | 2,065 | Development set, gold standard |
| `annotation-criteria.md` | | Annotation criteria |

The test set has 800 lines from 34 poems. These are the files that give the published results (see [`../README.md`](../README.md) and [`../reproduce.sh`](../reproduce.sh)).

The TSV files are tab-separated, UTF-8, with a header row. Fields are not quoted: read them without quote processing (e.g. `quoting=3` in pandas), as some lines in `merged_df_test_010.tsv` contain quotation marks.

### `gl_scansion_gold_test_010_corr.tsv`

- `text`: the line, as in the source edition
- `nbrMetSyll`: number of metrical syllables
- `stressPattern`: stressed metrical positions, separated by spaces (e.g. `2 6 10`)

### `merged_df_test_010.tsv`

The columns used in evaluation are:

- `workId`: poem ID. Lines are scanned one poem at a time.
- `metSylls`: metrical syllabification. Syllables are separated by `-` and words by spaces; `'` precedes a stressed syllable. Metrical licenses are marked as follows: `_` synalepha, `÷` dialepha, `^` syneresis, `#` dieresis.

Other columns: `author` and `title` of the poem, `lineId`, `origText` (the line, as in `text` above), `preproText` (the line after preprocessing), `lexSylls` and `nbrLexSyll` (lexical syllabification and number of lexical syllables), `stressPattern` and `nbrMetSyll` (as in the gold file). `grpId` groups lines for the grouped-lines condition when training T5 and LLM models, and `sel2` is a data split. The remaining columns (`part`, `isPoly`, `equivFinales`, `action`, `verifMets`, `errOrRhSt`) were used while sampling and annotating the corpus. None of these columns is needed for evaluation.

### `gl_scansion_gold_devtest_006.tsv`

- `lines`: the line
- `nbSyllGold`: number of metrical syllables
- `meterNbr`: stressed metrical positions, separated by spaces (despite the column name, this is the stress pattern, as `stressPattern` above)

The development set has no poem IDs or metrical syllabification.

## Provenance

The lines come from 19th-century Galician poetry. Part of the text comes from the TILG (Tesouro Informatizado da Lingua Galega), a corpus by the Instituto da Lingua Galega (ILG); we obtained ILG's permission to release the test and development sets including those data.

The scansion (metrical syllabification, number of metrical syllables and stressed positions) was annotated manually following the criteria in [`annotation-criteria.md`](annotation-criteria.md).

## License

The data in this folder are licensed under the [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/). This license applies to the data only; the code in this repository is licensed under GPLv3 (see [`../../LICENSE`](../../LICENSE)).

When using the TILG text, please also credit the source: Tesouro Informatizado da Lingua Galega (TILG), Instituto da Lingua Galega.
