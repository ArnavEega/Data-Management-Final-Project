# Federal IT Project Cost Overrun Prediction
Arnav Eega | CS 210 | Fall 2026

## Run

Once you extract the ZIP, go to the folder in your terminal window and type python -m pip install -r requirements.txt and then jupyter notebook. Open Final_Project.ipynb, restart the kernel, and execute all cells. This notebook builds a new database and rewrites all CSV files and plots saved to disk. There are no login credentials needed nor a database server required. My code runs on Python version 3.13.5.

## Data

Original screenshots can be found in data/. Source URLs include:

- https://itspending.us/download 

- https://www.itdashboard.gov/

## Database

My SQLite database and creation SQL script are located in database/. My notebook executes the necessary code to import three tables (agencies, investments, projects) to create the database and verifies integrity and the analysis view retrieval. The SQL script generates the tables from scratch, clearing any old records along the way. 

## Results

The results directory includes tables summarizing metrics and statistics generated during evaluations, alongside the execution log files generated throughout. Within the figures/ directory, there are six plots saved. Within this experiment, my grouped splitting approach uses a random state of 42. For both untrimmed and trimmed models, five-fold cross-validation was applied via grouping. However, my trimmed models utilize an untouched holdout dataset.

## Report & Acknowledgements

The Final_Report_Draft.pdf file is composed of six pages of analysis summaries and explanations, rather than the actual final report document. As stated in the guidelines, all contents must be original, including citations of tools utilized wherever applicable. In this assignment, I received help from ChatGPT regarding coding, analysis, packaging, and writing my reports. It is important to customize and review your own document prior to submission.
