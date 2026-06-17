Dataset readme

This folder contains several folders and R data files

1. [folder] Aqualog responsivity curve (called 'tryptophan dilution series' in manuscript).
Subfolders:
	- EEMs post processing
		Processed EEM data.
	- PARAFAC
		PARAFAC data objects.
	- Sample Queue Processing
		Raw data objects output by the Aqualog, and then collated automatically by the SampleQueue R package.

2. [folder] Bro amino acids
Subfolders:
	- converted CSV files
		amino acid sample EEM data in csv format
	- converted CSV files normalised
		as above, but with each EEM individually normalised to its own maximum intensity
	- converted CSV files raw
		fundamentally the same as 'converted CSV files', but generated from scratch in the R notebook within the Appendix.

3. [folder] MDL and MQL EEM objects
Contains EEM objects in csv format for the long-term background, detection limit and quantification limit for our laboratory's Aqualog spectrometer. 
Generated using 231 individual measurements of lab reagent water (Milli-Q; 18.2 ohm) in 3.5 mL quartz sample cuvettes (Hellma 110-10-40 equivalent) across approximately two years of measurements. These scans are incorporated in triplicate within our analytical runs. 
Please email me (Matt; matt.harris@earthsciences.nz) if you would like individual EEMs of these pure water measurements. 

4. [folder] PARAFAC data files
Files produced when PARAFAC modelling. Can be generated from scratch using the main .Rmd file in the repository.

5. [folder] CS3 data files
files produced using the CS3 package. Can be generated from scratch using the main .Rmd file in the repository.

6. .rds files
R data files of spectra from derived from the TRP PARAFAC component used for the 'modelled' spectral lines in figure 2.

7. SG terms
An .rda file containing the default Savitzky-Golay smoothing terms from the CS3 R package.