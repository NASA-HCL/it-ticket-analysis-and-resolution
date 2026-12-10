# Case sources

The starter runs with the fictional sample_tickets.json. To reproduce the selected reference library from the team's rawdataset.csv or its English IT Support subset, run this from the repository root.

    python scripts/prepare_data.py /path/to/rawdataset.csv

The input dataset is the team's copy of Tobias Bueck's Customer Support Tickets dataset, published under CC BY-NC 4.0. Attribution and use terms: https://huggingface.co/datasets/Tobi-Bueck/customer-support-tickets

The script selects language en and queue IT Support, then matches the sample manifest by a digest of the original subject and body. IDs remain stable if row order changes. The manifest selects the previously prepared 25 historical records and 8 distinct evaluation inputs. Differences in the source text are reported before output is written.

| Local file | Purpose |
| --- | --- |
| data/local/historical_review_sample.csv | Original columns and stable case IDs for evidence review |
| evaluation/local/test_ticket_inputs.csv | Held-out ID, subject and body |
| evaluation/local/source_labels.csv | Original type and priority for evaluator use |

Source type and priority are partial reference labels. Reviewers still need to label relevance, subcategory and acceptable actions. A support reply can request clarification, suggest a step or document an outcome. Inspect it before recommending a resolution. Use only records suitable for the analyst's access level. The starter app uses synthetic fixtures for shared demos.
