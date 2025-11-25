# Steam Game Data Collection & Review Analysis
**Author:** Musa Usman  
**Affiliation:** Department of Business Mathematics and Data Science, University of Hohenheim  

---

## Overview

This repository contains an end-to-end workflow for collecting, processing, and analysing game-related data from the Steam platform.  
The project combines data from the **SteamSpy API**, the **Steam Web API**, and the **Steam Review API**, and includes automated retrieval, cleaning, transformation, and analysis of game metadata and user reviews.

The workflow demonstrates:

- Automated API-based data acquisition  
- Cleaning and processing of nested JSON structures  
- Cursor-based pagination for large-scale review scraping  
- Extraction of detailed game information  
- Time-series visualisation of positive vs negative reviews  
- Modular and reproducible R scripts  

All datasets are stored in `.RData` format for reproducibility.

---

## Data Collection Summary

### **1. Top 100 Most Played Steam Games (SteamSpy API)**
Retrieves metadata for the current top 100 games, including:

- titles, genres, and release information  
- pricing and discounts  
- owner and player statistics  

This situates the selected game within the global market context.

### **2. Game Details (Steam Web API)**
Extracts comprehensive metadata such as:

- game description  
- developer information  
- age requirements  
- release date  
- supported languages  
- price and categories  

### **3. Recent User Reviews (Steam Review API)**
The script `231030_SK_Collect_Steam_Reviews.R` retrieves up to 100 pages of recent reviews using:

- cursor extraction  
- URL encoding fixes (`+` → `%2B`)  
- JSON flattening  
- conversion of Unix timestamps to POSIXct  
- duplicate detection  
- automatic loop termination  

Collected attributes include:

- review text  
- time of creation and update  
- positive/negative indicator  
- user playtime (total and at review)  
- early-access indicator  
- weighted vote score  

### **4. Review Summary Statistics**
Extracted via `query_summary`, including:

- total reviews  
- total positive reviews  
- positivity ratio  
- purchase-type breakdown  

---

## Analysis Overview

The analysis script calculates:

### **Game Metadata Insights**

- game name and description  
- release date and age rating  
- developer and supported languages  
- pricing structure  
- genre classification  
- player/owner statistics  

### **Review Behaviour Insights**

- number of collected reviews  
- earliest and latest review dates  
- min/mean/max playtime  
- playtime at time of review  
- reviews written during early access  

### **Positive vs Negative Review Timeline**

A time-series plot showing daily numbers of:

- positive reviews  
- negative reviews  

---

## Purpose of the Project

This project demonstrates the ability to:

- work with real-world REST APIs  
- extract, clean, and transform large JSON datasets  
- design reproducible data workflows  
- analyse user behaviour and sentiment patterns  
- create analytical summaries and visualisations in R  

It represents a complete data acquisition and analysis pipeline from raw API responses to interpretive insights.

---

## Citation

If referencing this work, please cite:

**Usman, M. (2025). _Steam Game Data Collection & Review Analysis_. Data Science Portfolio Project, University of Hohenheim.**
